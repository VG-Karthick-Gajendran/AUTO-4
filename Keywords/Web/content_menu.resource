*** Settings ***
Documentation     This content menu resource file has all the content menu keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Include Additional Entities
    [Arguments]    ${entity_name}    ${bind_as}
    [Documentation]    It is used to include the additional entities in assign document authoring
    Click Element In VLMS    ${button.content.assign.authoring.additional_entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.content.assign.authoring.additional_entity}    ${MEDIUM_WAIT}    Entity dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${dropdown.content.assign.authoring.additional_entity}    5
    Javascript Input Text    ${textbox.content.assign.authoring.additional_entity}    ${entity_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${dropdown.content.additional_entity.newvalue}    Update Dynamic Value    ${dropdown.content.additional_entity.value}    ${entity_name}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${dropdown.content.additional_entity.newvalue}
    IF    '${status}' == 'False'    Javascript Click    ${dropdown.content.additional_entity.newvalue}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.save}
    IF    '${status}' == 'False'    Javascript Click    ${button.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${updated_entity_name1}    Replace String    ${entity_name}    ${SPACE}\[    **
    ${updated_entity_name2}    Replace String    ${updated_entity_name1}    ]    **
    ${web.label.vlms.content.assign.authoring.new.additional_entity}    Update Dynamic Value    ${label.content.assign.authoring.additional_entity}    ${updated_entity_name2}
    Wait Until Element Is Visible    ${web.label.vlms.content.assign.authoring.new.additional_entity}    ${MEDIUM_WAIT}    Added entity is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Value For Radio Button    BindCopy    ${bind_as}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enable/Disable Decision Tree Action
    [Arguments]    ${option}    ${decision_tree}
    [Documentation]    It is used to enable the decision tree in assign document authoring
    ${button.content.assign.authoring.newdecision_tree}    Update Dynamic Value    ${button.content.assign.authoring.decision_tree}    ${option}
    Scroll Element Into View    ${button.content.assign.authoring.newdecision_tree}
    Click Element In VLMS    ${button.content.assign.authoring.newdecision_tree}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${option}'=='Yes'
        Wait Until Element Is Visible    ${dropdown.content.assign.authoring.decision_tree}    ${MEDIUM_WAIT}    Decision tree dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        Select From List By Label    ${dropdown.content.assign.authoring.decision_tree}    ${decision_tree}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Choose Assignee Type
    [Arguments]    ${assignee}    ${dropdown_value}
    [Documentation]    It is used to choose the assignee from assign type radio button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    AssignType    rbtn${assignee}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${assignee}'!='assignMe'
        Select Value From Dropdown    AssignToGroup-container    ${dropdown_value}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Work Flow
    [Arguments]    ${workflow}
    [Documentation]    It is used to select the Work flow from dropdown
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    WorkFlow    ${workflow}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.assign.authoring.review_workflow}    ${MEDIUM_WAIT}    Review workflow is not visible after waiting for ${MEDIUM_WAIT} seconds

Add Content Library Using Decision Tree
    [Arguments]    ${message}    ${grid_list}    ${button_name}
    [Documentation]    It is used to Add Content Library Using Decision Tree
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Content Generation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Decision Tree
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Answers For Questions In Decision Tree    ${grid_list}    ${button_name}

Select Previous/Next Button In Decision Tree
    [Arguments]    ${button_option}
    [Documentation]    It is used to select previuos or next button
    ${button.content.author.doc.decision_tree.newprevious/next}    Update Dynamic Value    ${button.content.author.doc.decision_tree.previous/next}    ${button_option}
    Click Element In VLMS    ${button.content.author.doc.decision_tree.newprevious/next}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Icon From Plugins Tab
    [Arguments]    ${tab}    ${icon}
    [Documentation]    It is used to select option from plugins tab in a document
    Navigate To Page Title Tab    ${tab}
    Navigate To Ribbon Tabs In Document    Plugins
    Select Frame    ${iframe.content.document_frame}
    Select Frame    ${iframe.content.document.frame_editor}
    ${web.img.vlms.content.author.doc.plugins.newoption}    Update Dynamic Value    ${web.img.vlms.content.author.doc.plugins.option}    ${icon}
    ${status}    Run Keyword And Return Status   Wait Until Element Is Visible    ${web.img.vlms.content.author.doc.plugins.newoption}    ${MEDIUM_WAIT}
    IF    "${status}" == "True"
        Click Element In VLMS    ${web.img.vlms.content.author.doc.plugins.newoption}
    ELSE
        ${split_icon}    Split String    ${icon}
        ${web.img.vlms.content.author.doc.plugins.newoption}    Update Dynamic Value    ${web.img.vlms.content.author.doc.plugins.option}    ${split_icon}[0]
        Click Element In VLMS    ${web.img.vlms.content.author.doc.plugins.newoption}
    END
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Document For Peer Review/Approval
    [Arguments]    ${message}    ${page_title}    ${author_data}
    [Documentation]    It is used to route document for peer review/approval
    Accept Document And Accept The Popup    ${message}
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
    IF    'RouteFor' in ${author_data}    Select Value From Dropdown with Text    Route    ${author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${author_data}[RouteFor]' == 'Peer Review/Collaborative Authoring'
        Select Users For Peer Review    ${REVIEWER}    ${author_data}[Tenure]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TransferTask' in ${author_data}    Select Value For Radio Button    Review    ${author_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${author_data}    Select Value From Dropdown    Transferto    ${author_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    IF    'TransferTenure' in ${author_data}    Enter Text In Mandatory Fields    TranferTenure    ${author_data}[TransferTenure]
    IF    'Comments' in ${author_data}    Enter Text In Mandatory Fields    Comments    ${author_data}[Comments]
    IF    'Button' in ${author_data}    Select Submit/Reset Button    ${author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${author_data}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for ${author_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Select Users For Peer Review
    [Arguments]    ${grid_list}    ${tenure_days}
    [Documentation]    It is used to select users for Peer review
    @{list}    Split String    ${grid_list}    |
    FOR    ${key}    IN    @{list}
        ${status}    Run Keyword And Return Status   Wait Until Element Is Visible    ${dropdown.tmplate.create.peerrivew.routeto}    ${SHORT_WAIT}
        IF    '${status}' == 'True'
            Click Element In VLMS    ${dropdown.tmplate.create.peerrivew.routeto}
            Wait Until Element Is Visible    ${textbox.content.create.template.peerreview.routeto.search_user}    ${MEDIUM_WAIT}    Search box is not visible after waiting for ${MEDIUM_WAIT} seconds
            Input Text    ${textbox.content.create.template.peerreview.routeto.search_user}    ${key}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${textbox.content.create.template.peerreview.routeto.search_user.option.updated}    Update Dynamic Value    ${textbox.content.create.template.peerreview.routeto.search_user.option}    ${key}
            Wait Until Element Is Visible    ${textbox.content.create.template.peerreview.routeto.search_user.option.updated}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${textbox.content.create.template.peerreview.routeto.search_user.option.updated}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            Wait Until Element Is Visible    ${textbox.content.author.doc.route.search_user}    ${MEDIUM_WAIT}    Search box is not visible after waiting for ${MEDIUM_WAIT} seconds
            Input Text    ${textbox.content.author.doc.route.search_user}    ${key}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${checkbox.content.author.document.peerreview.routeto.search_user.option.updated}    Update Dynamic Value    ${checkbox.content.author.document.peerreview.routeto.search_user.option}    ${key}
            Scroll Till Element Is Visible    ${checkbox.content.author.document.peerreview.routeto.search_user.option.updated}
            Wait Until Element Is Visible    ${checkbox.content.author.document.peerreview.routeto.search_user.option.updated}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Wait Until Time    1
            Click Element In VLMS    ${checkbox.content.author.document.peerreview.routeto.search_user.option.updated}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.content.author.doc.route.peer_tenure}    ${SHORT_WAIT}
    Input Text    ${textbox.content.author.doc.route.peer_tenure}    ${tenure_days}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Ribbon Tabs In Document
    [Arguments]    ${rib_tab}
    [Documentation]    It is used to navigate to ribbon tab in document
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Down In Document    15
    ${label.content.document.new_rib_tab}    Update Dynamic Value    ${label.content.document.rib_tab}    ${rib_tab}
    Select Frame    ${iframe.content.document_frame}
    Select Frame    ${iframe.content.document.frame_editor}
    Wait Until Element Is Visible    ${label.content.document.new_rib_tab}    ${LONG_WAIT}    ${rib_tab} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.document.new_rib_tab}
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Left Menu In Document
    [Arguments]    ${left_menu}
    [Documentation]    It is used to navigate to ribbon tab in document
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Until Element Is Visible    ${iframe.content.document_frame}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.content.document_frame}
    Select Frame    ${iframe.content.document.frame_editor}
    ${button.content.document.newleft_menu}    Update Dynamic Value    ${button.content.document.left_menu}    ${left_menu}
    Wait Until Element Is Visible    ${button.content.document.newleft_menu}    ${MEDIUM_WAIT}    ${left_menu} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content.document.newleft_menu}

Select Edit/SaveDraft Button
    [Arguments]    ${button_option}
    [Documentation]    It is used to select submit or reset button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.newedit/save_draft}    Update Dynamic Value    ${button.edit/save_draft}    ${button_option}
    Wait Until Element Is Visible    ${button.newedit/save_draft}    ${MEDIUM_WAIT}
    Scroll Element Into View    ${button.newedit/save_draft}
    Click Element In VLMS    ${button.newedit/save_draft}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Element Should Be Disabled    ${button.newedit/save_draft}
    IF    '${status}'=='False'    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Initiate Authoring Task
    [Arguments]    ${initiate_data}
    [Documentation]    It is used to enter details in Initiate Authoring Task Page
    # robocop: disable=bad-indent
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.assign.document.initiate.authoring_task}    ${MEDIUM_WAIT}    Initiate Authoring Task page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'AuthoringFor' in ${initiate_data}    Select Value For Radio Button    ExistEnt    ${initiate_data}[AuthoringFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityName' in ${initiate_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Input Text    id=txtEntitySystemName    ${initiate_data}[EntityName]
    END
    IF    'TaskType' in ${initiate_data}    Select Value For Radio Button    DocType    ${initiate_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${initiate_data}
        Click Element In VLMS    ${label.content.assign.document.initiate.entity_search}
        Input Text    ${label.content.assign.document.initiate.entity_search}    ${initiate_data}[Entity]
        ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${initiate_data}[Entity]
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

Verify Document Is Routed For Peer Review/Review/Approval
    [Arguments]    ${login_user}    ${login_password}    ${message}    ${reason}=None    ${route_for}=None
    [Documentation]    It is used to Verify Document is Routed for Peer Review or Review or Approval
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${logged_user}    ${date_time}    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    ${reason}
    ${time_zone}    Get Timezone
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${APPROVED_DOC_DETAILS}    Create Dictionary
    Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed By    ${logged_user}
    ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
    Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed On    ${date_time_zone}
    Set Suite Variable    ${APPROVED_DOC_DETAILS}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${message}    ${actual_msg}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.success_alert.ok}
    IF    '${status}' == 'False'    Javascript Click    ${button.success_alert.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Append Content Library To The Document
    [Arguments]    ${tab}    ${icon}
    [Documentation]    It is used to Append Content Library To The Document
    Select Icon From Plugins Tab    ${tab}    ${icon}

Navigate To Author Document
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Document
    Navigate To Module Tab    Content    Author    Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}

Navigate To Initiate Authoring Task
    [Documentation]    This keyword will navigate to initiate authoring task page
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Initiate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Comments In Document
    [Arguments]    ${comment}
    [Documentation]    It is used to Add Comments For Peer Review Document
    Wait Until Element Is Visible    ${label.content.assign.authoring.peer_review.add_comment}    ${MEDIUM_WAIT}    Add comments label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.assign.authoring.peer_review.add_comment}
    Wait Until Element Is Visible    ${textbox.content.assign.authoring.peer_review.comment}    ${MEDIUM_WAIT}    Comment textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Input Text    ${textbox.content.assign.authoring.peer_review.comment}    ${comment}
    Click Element In VLMS    ${button.content.assign.authoring.peer_review.addcomment}
    Wait Until Element Is Visible    ${label.content.assign.authoring.peer_review.add_comment.add_reply}    ${MEDIUM_WAIT}    Add Reply label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Texts In Chatbox
    [Arguments]    ${text_message}
    [Documentation]    Send text in chat while reviewing document
    Wait Until Element Is Visible    ${textbox.content.assign.authoring.peer_review.chat}    ${MEDIUM_WAIT}    Chat textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Javascript Input Text    ${textbox.content.assign.authoring.peer_review.chat}    ${text_message}
    Click Element In VLMS    ${button.content.assign.authoring.peer_review.add_chat}
    Wait Until Element Is Visible    ${label.content.assign.authoring.peer_review.add_chat}    ${MEDIUM_WAIT}    Chat is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${expected_message}    Get Text    ${label.content.assign.authoring.peer_review.add_chat}
    Verify String Should Be Equal    ${expected_message}    ${text_message}
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Comments And Comment In Document
    [Arguments]    ${comment}
    [Documentation]    Navigate To Comments and Comment In Document
    Navigate To Left Menu In Document    comments
    Add Comments In Document    ${comment}

Navigate To Chat Box And Enter Text
    [Arguments]    ${text_message}
    [Documentation]    Navigate To Chat Box and Enter Text
    Navigate To Left Menu In Document    chat
    Add Texts In Chatbox    ${text_message}

Navigate To Assign Document Authoring
    [Arguments]    ${content_type}=Operational Qualification
    [Documentation]    This keyword will navigate to initiate Assign Document Authoring page
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task From The Section    Initiated    Task ID    ${content_type}    Initiated
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Assign Document Author
    [Arguments]    ${assign_document_data}    ${username}    ${password}
    [Documentation]    This Keyword Will Assign document to author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${DOC_NO}    Enter Details In Assign Document Authoring    ${assign_document_data}
    Enter Details In Reviewer WorkFlow    ${assign_document_data}
    Enter Details In Approval WorkFlow    ${assign_document_data}
    Verify Added Approval Details    ${assign_document_data}
    IF    'Approvers' in ${assign_document_data}    Verify Deleted Approver    ${APPROVER}
    ${AUTHOR_DOC_APPROVER}    Get Element Attribute    ${dropdown.content.assign.document.approver_wf.selected_approver}    Value
    Set Suite Variable    ${AUTHOR_DOC_APPROVER}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${username}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Set Suite Variable    ${DOC_NO}

Verify Entity Is Selected
    [Arguments]    ${entity}
    [Documentation]    Verify Entity is selected in initiate task page
    ${label.content.assign.document.initiate.newselected_entity}    Update Dynamic Value    ${label.content.assign.document.initiate.selected_entity}    ${entity}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.assign.document.initiate.newselected_entity}    ${MEDIUM_WAIT}    Selected Entity is not visible after waiting for ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Content Function Is Pre-populated
    [Documentation]    Verify Content Function Is Pre-populated
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.assign.document.initiate.content_function}    ${MEDIUM_WAIT}    Content Function is not visible after waiting for ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Success Message In Document Tab
    [Arguments]    ${message}    ${button_option}
    [Documentation]    Verify Success Message Message In Document Tab
    Select Frame    ${iframe.content.document_frame}
    Verify Notification Popup    ${message}    ${button_option}
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Delivery Type In Content Library Tab
    [Arguments]    ${row}    ${delivery_type}
    [Documentation]    Verify Delivery Type In Content Library Tab
    Run Keyword And Continue On Failure    Scroll Till Element Is Visible    ${label.content_library.table.delivery_type_header}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content_library.table.delivery_type_header}    ${MEDIUM_WAIT}    Deliverable Type is not visible after waiting for ${MEDIUM_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Enabled    ${label.content_library.table.delivery_type_header}    ${MEDIUM_WAIT}    Deliverable Type is not visible after waiting for ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Table Cell Should Contain    ${label.content_library.table}    ${row}    8    ${delivery_type}

Verify Filter Option In Content Library Frame Screen
    [Arguments]    ${column}    ${index}    ${input_text}
    [Documentation]    This Keyword Will Click View Icon and Verify Filtered Data In View Details Is Visible
    ${textbox.lbframe_screen.newfilter_box}    Update Dynamic Values    ${textbox.lbframe_screen.filter_box}    ${column}    ${index}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${textbox.lbframe_screen.newfilter_box}    ${MEDIUM_WAIT}
    Input Text    ${textbox.lbframe_screen.newfilter_box}    ${input_text}
    ${label.lbframe_screen.filter.newcontent}    Update Dynamic Value    ${label.lbframe_screen.filter.content}    ${input_text}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.lbframe_screen.filter.newcontent}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Content Library Has Been Saved
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify Content Library Has Been Saved by notification
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    ${message}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Log    ${message} Message is Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${button.content_library.saved.notification.newok}    Update Dynamic Value    ${button.content_library.saved.notification.ok}    ${button_option}
    Wait Until Element Is Visible    ${button.content_library.saved.notification.newok}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content_library.saved.notification.newok}
    Click Navigation Buttons In Screen    Close

Generate Content Library
    [Documentation]    This keyword will generate content library
    Click Button In VLMS    Generate
    Wait Till Loading Icon Is Invisible    ${label.status_popup}

Navigate To Page Tab And Click Additional Information
    [Arguments]    ${message}    ${page_tab}    ${tab_name}
    [Documentation]    Navigate To Author Document And Click Tab In Additional Information
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    Additional Information
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${tab_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Content Library Is Highlighted In Green Colour
    [Arguments]    ${row}
    [Documentation]    This keyword is used to Verify Content Library Is Highlighted In Green Colour
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content_library.table.delivery_type_header}    ${MEDIUM_WAIT}    Deliverable Type is not visible after waiting for ${MEDIUM_WAIT}
    FOR    ${index}    IN    1    8
        Run Keyword And Continue On Failure    Element Should Be Visible    //table//tr[${row}]//td[${index}]//span[contains(@style,"Green")]
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Get Decision Tree Content Deliverables
    [Documentation]    This keyword is used to Get Decision Tree Content Deliverables
    Navigate To Page Title Tab    Content Generation
    @{DELIVERABLES_LIST}    Create List
    Wait Until Element Is Visible    ${label.content.author.document.content_generation.deliver_type.decision_tree}    ${MEDIUM_WAIT}    Decision Tree deliverable type is not visible after waiting for ${MEDIUM_WAIT}
    ${count}    Get Element Count    ${label.content.author.document.content_generation.deliver_type.decision_tree}
    FOR    ${index}    IN RANGE    1    ${count}+1
        ${content_type}    Get Text    (${label.content.author.document.content_generation.content_lib_type})[${index}]
        ${content_lib}    Get Text    (${label.content.author.document.content_generation.content_library})[${index}]
        ${deliverable}    Set Variable    ${content_type} Content Library : ${SPACE}${SPACE}1. ${content_lib}
        Append To List    ${DELIVERABLES_LIST}    ${deliverable}
    END
    Set Test Variable    @{DELIVERABLES_LIST}

Verify View Decision Tree Screen
    [Arguments]    ${author_data}
    [Documentation]    This keyword is used to Verify View Decision Tree Screen with content library for each answer and Deliverables
    Wait Until Element Is Visible    ${button.content_generation.process_flow_diagram}    ${MEDIUM_WAIT}    Process Flow Diagram button is not visible after waiting for ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.content_generation.process_flow_diagram}
    IF    '${status}' == 'False'    Javascript Click    ${button.content_generation.process_flow_diagram}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content_generation.process_flow_diagram.view_decision_tree}    ${MEDIUM_WAIT}    View Decision Tree screen is not visible after waiting for ${MEDIUM_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${img.content_generation.process_flow.decision_tree_diagram}    ${MEDIUM_WAIT}    Decision Tree diagram is not visible after waiting for ${MEDIUM_WAIT}
    Scroll To Element    //span[contains(@id,'DecistionTree_ddlDiagramView')]/parent::span/span/b
    wait until time    1
    IF    'DiagramView' in ${author_data}    Select Value From Dropdown    DecistionTree_ddlDiagramView    ${author_data}[DiagramView]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.process_flow_diagram.decision_tree.deliverables}    ${SHORT_WAIT}    Deliverables is not visible after waiting for ${MEDIUM_WAIT}
    Run Keyword And Continue On Failure    Scroll To Element    ${label.content.author.document.process_flow_diagram.decision_tree.deliverables}
    ${decision_deliverables}    Get Element Attribute    ${label.content.author.document.process_flow_diagram.decision_tree.deliverables}    title
    FOR    ${key}    IN    @{DELIVERABLES_LIST}
        IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Run Keyword And Continue On Failure    Should Contain    ${decision_deliverables}    ${key}    None    True    ignore_case=True    strip_spaces=False    collapse_spaces=True
    END
    @{list}    Split String    ${author_data}[Answers]    |
    Wait Until Element Is Visible    ${label.content.author.document.process_flow_diagram.decision_tree.q1_answer}    ${MEDIUM_WAIT}
    ${q1_ans}    Get Element Attribute    ${label.content.author.document.process_flow_diagram.decision_tree.q1_answer}    title
    IF   '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Contain    ${q1_ans}    ${list}[0]
    ${q2_ans}    Get Element Attribute    ${label.content.author.document.process_flow_diagram.decision_tree.q2_answer}    title
    Run Keyword And Continue On Failure    Should Contain    ${q2_ans}    ${list}[1]
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.process_flow_diagram.decision_tree_details_table}    ${MEDIUM_WAIT}    Decision Tree Details table is not visible after waiting for ${MEDIUM_WAIT} Seconds
    Run Keyword And Continue On Failure    Scroll Till Element Is Visible    ${label.content.author.document.process_flow_diagram.decision_tree_details_table}
    Run Keyword And Continue On Failure    Click Element In VLMS    ${label.content.author.document.process_flow_diagram.decision_tree_details_table}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Click Navigation Buttons In Screen    Close

Navigate To Review Document And Edit The Document
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Review Document and Edit the document
    Navigate To Module Tab    Content    Review    Document    Review Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.document.edit}
    IF    '${status}'=='True'
        Click Button In VLMS    Edit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Down In Document    30
    Edit Document In Vlms    Review It
    Click Button In VLMS    Save Draft
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Document Saved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Peer Review/Review The Document
    [Arguments]    ${tab}    ${peer_review_data}    ${document}=Label
    [Documentation]    It is used to Peer Review/Review The Document
    Navigate To Page Title Tab    ${tab}
    IF    '${peer_review_data}[AddAttachment]' == 'Review'
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    //span[text()='Activity']//parent::th    ${SHORT_WAIT}
        Scroll To Element    //span[text()='Activity']//parent::th
        wait until time    1
        Add Attachments
        Verify Success Message For Attachments
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${peer_review_data}    Select Value For Radio Button    ConfirmReview    ${peer_review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${peer_review_data}    Select Value For Radio Button    rbtntransfer    ${peer_review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assign_doc.default_content_type}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    IF    '${document}'=='Label'
        Wait Until Element Is Visible    ${label.assign_doc.default_doc_no}
        ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    END
    IF    '${document}'=='Link'
        Wait Until Element Is Visible    ${label.assign_doc.test.default_doc_no}
        ${doc_no}    Get Text    ${label.assign_doc.test.default_doc_no}
    END
    Wait Until Element Is Visible    ${label.assign_doc.default_entity_name}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    Wait Until Element Is Visible    ${label.assign_doc.default_entity_no}    ${MEDIUM_WAIT}    Entity no is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.assign_doc.default_exe_no}    ${SHORT_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='True'
        ${exe_no}    Get Text    ${label.assign_doc.default_exe_no}
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} Execution ${exe_no} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    IF    'TransferTo' in ${peer_review_data}    Select Value From Dropdown    Transferto    ${peer_review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${peer_review_data}    Enter Text In Mandatory Fields    Comments    ${peer_review_data}[Comments]
    IF    'Button' in ${peer_review_data}    Select Submit/Reset Button    ${peer_review_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='False'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
     IF    'CCVS' in ${peer_review_data} and '${status}'=='False'
        ${EXP_SUCCESS_MSG}    Set Variable    Change Control Validation Summary execution ${document_no} for ${EXECUTION_TASK_ENTITY} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END

Peer Review/Review The QSR
    [Arguments]    ${tab}    ${peer_review_data}    ${document}=Label
    [Documentation]    It is used to Peer Review/Review The Document
    Navigate To Page Title Tab    ${peer_review_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${peer_review_data}[AddAttachmentQSR]' == 'Review'
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${peer_review_data}    Select Value For Radio Button    ConfirmReview    ${peer_review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${peer_review_data}    Select Value For Radio Button    rbtntransfer    ${peer_review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.assign_doc.default_exe_no}    ${SHORT_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='True'
        ${exe_no}    Get Text    ${label.assign_doc.default_exe_no}
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} Execution ${exe_no} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    IF    'TransferTo' in ${peer_review_data}    Select Value From Dropdown    Transferto    ${peer_review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data}    Select Checkbox    ${checkbox.QSR.review.completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${peer_review_data}    Enter Comments with Contains ID    Comments    ${peer_review_data}[Comments]
    IF    'Button' in ${peer_review_data}    Click Element In VLMS    ${label.content.Assign_deliverables.Submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='False'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END    

Verify Document Is Reviewed
    [Arguments]    ${login_user}    ${login_password}    ${message}
    [Documentation]    It is used to Verify Document is Reviewed
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Contain    ${actual_msg}    ${message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.success_alert.ok}
    IF    '${status}' == 'False'    Javascript Click    ${button.success_alert.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Click Add Approval Button
    [Documentation]    It is uaed to click on add approval button in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content.assign.document.add_approver}    ${MEDIUM_WAIT}    Add button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Button    ${button.content.assign.document.add_approver}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Approver/Reviewer
    [Arguments]    ${group_name}    ${approver}
    [Documentation]    It is used to select Approver in Approver WorkFlow and Reviewer in Reviewer Workflow
    Wait Until Time    1
    Wait Until Element Is Visible    ${dropdown.content.assign.document.approver}    ${LONG_WAIT}
    Click Element In VLMS    ${dropdown.content.assign.document.approver}
    ${label.content.assign.document.approver.newgroup_plus}    Update Dynamic Value    ${label.content.assign.document.approver.group_plus}    ${group_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.content.assign.document.approver.newgroup_plus}    ${MEDIUM_WAIT}    Group plus label is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.assign.document.approver.newgroup_plus}
    ${checkbox.content.assign.document.newapprover}    Update Dynamic Value    ${checkbox.content.assign.document.approver}    ${approver}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.content.assign.document.newapprover}    ${MEDIUM_WAIT}    ${approver} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Checkbox    ${checkbox.content.assign.document.newapprover}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.assign.document.approver.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Approval WorkFlow
    [Arguments]    ${assign_document_data}
    [Documentation]    It is used to enter approval details in Approval workFlow
    IF    'Approvers' in ${assign_document_data}
        Click Add Approval Button
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Approver/Reviewer    ${assign_document_data}[ApproverGroupName]    ${APPROVER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'FunctionalRole' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvApprove_ctl03_ddlF    ${assign_document_data}[FunctionalRole]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalPeriod' in ${assign_document_data}    Input Text    ${textbox.content.assign.document.approver.approval_period}    ${assign_document_data}[ApprovalPeriod]
    IF    'AlertFrequency' in ${assign_document_data}    Input Text    ${textbox.content.assign.document.approver.alert_frequency}    ${assign_document_data}[AlertFrequency]
    IF    'ApproverSerialorParallel1' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvApprove_ctl03_ddlS    ${assign_document_data}[ApproverSerialorParallel1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approvers' in ${assign_document_data}    Click Add Approval Button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Reviewer WorkFlow
    [Arguments]    ${assign_document_data}
    [Documentation]    It is used to enter reviewer details in Reviewer WorkFlow
    IF    'AddReviewers' in ${assign_document_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${button.content.assign.document.add_reviewer}    ${MEDIUM_WAIT}    Add Reviewer button is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${button.content.assign.document.add_reviewer}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Approver/Reviewer    ${assign_document_data}[ReviewerGroupName]    ${assign_document_data}[AddReviewers]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ReviewerFunctionalRole' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl04_ddlFunctionalRole    ${assign_document_data}[ReviewerFunctionalRole]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewPeriod' in ${assign_document_data}    Input Text    ${textbox.content.assign.document.reviewer.review_period}    ${assign_document_data}[ReviewPeriod]
    IF    'ReviewerAlertFrequency' in ${assign_document_data}    Input Text    ${textbox.content.assign.document.reviewer.alert_frequency}    ${assign_document_data}[ReviewerAlertFrequency]
    IF    'ReviewerSerialorParallel1' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl04_ddlSerial    ${assign_document_data}[ReviewerSerialorParallel1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Added Approval Details
    [Arguments]    ${assign_document_data}
    [Documentation]    It is used to Verify added approver details in approval work flow for assign document authoring
    IF    'Approvers' in ${assign_document_data}
        Wait Until Element Is Visible    ${label.content.assign.document.approver.add.approver}    ${MEDIUM_WAIT}    Approver is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${actual_approver}    Get Text    ${label.content.assign.document.approver.add.approver}
        Verify String Should Contain    ${actual_approver}    ${assign_document_data}[Approvers]
    END
    IF    'FunctionalRole' in ${assign_document_data}
        Wait Until Element Is Visible    ${label.content.assign.document.approver.add.alert_frequency}    ${MEDIUM_WAIT}    Functional functional_role label is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${actual_functional_role}    Get Text    ${label.content.assign.document.approver.add.functional_role}
        Verify String Should Contain    ${actual_functional_role}    ${assign_document_data}[FunctionalRole]
    END
    IF    'ApprovalPeriod' in ${assign_document_data}
        ${actual_approval_period}    Get Text    ${label.content.assign.document.approver.add.alert_frequency}
        Verify String Should Contain    ${actual_approval_period}    ${assign_document_data}[ApprovalPeriod]
    END
    IF    'AlertFrequency' in ${assign_document_data}
        Wait Until Element Is Visible    ${label.content.assign.document.approver.add.alert_frequency}    ${MEDIUM_WAIT}    Alert frequency label is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${actual_alert_frequency}    Get Text    ${label.content.assign.document.approver.add.alert_frequency}
        Verify String Should Contain    ${actual_alert_frequency}    ${assign_document_data}[AlertFrequency]
    END
    IF    'ApproverSerialorParallel1' in ${assign_document_data}
        ${actual_review}    Get Text    ${label.content.assign.document.approver.add.serial/parallel}
        Verify String Should Contain    ${actual_review}    ${assign_document_data}[ApproverSerialorParallel1]
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Deleted Approver
    [Arguments]    ${approver}
    [Documentation]    It is used to Verify deleted approval under Approval WorkFlow in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Delete Approver    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Delete Approver    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.content.assign.document.approver.delete.newapprover}    Update Dynamic Value    ${label.content.assign.document.approver.delete.approver}    ${approver}
    ${approver_status}    Run Keyword And Return Status    Wait Until Element Is Not Visible    ${label.content.assign.document.approver.delete.newapprover}    ${SHORT_WAIT}    ${approver} is visble after waiting for ${SHORT_WAIT} seconds
    IF    '${approver_status}'=='True'
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Delete Approver
    [Arguments]    ${index}
    [Documentation]    It is used to delete Approver under Aprroval workflow in assign document authoirng page
    Wait Until Element Is Clickable And Click    (${button.content.assign.document.delete})[${index}]    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Document From My Task List
    [Arguments]    ${doc_id}
    [Documentation]    Is is used to navigate to the document from My Task list
    Click Top Menu Icons    Home
    Navigate To Dashboard Title Tabs    Task List    My Task
    Click Document Id From My Task    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Document Page Title
    [Arguments]    ${doc_id}    ${message}    ${page_title}
    [Documentation]    Is it used to navigate to the Author Document page
    Navigate To Document From My Task List    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Approve Document
    [Arguments]    ${doc_id}    ${message}    ${page_tab}
    [Documentation]    It is used to navigate to Approve Document page
    Navigate To Document From My Task List    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Trace Matrix In Document
    [Arguments]    ${page_title}
    [Documentation]    It is used to Navigate To Trace Matrix In Document Window
    Navigate To Page Title Tab    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Trace Matrix
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to Continue?    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Do you want to Continue?    btncnfrmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}    ${MEDIUM_WAIT}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.view_icon.view_details.frame}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.view_icon.view_details.frame}

Verify Spread View Tab Is Displayed In Trace Matrix
    [Documentation]    It is used to Verify Spread View Tab Is Displayed In Trace Matrix
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.spread_view}    ${LONG_WAIT}    Spread view label is not visible after waiting for ${LONG_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Trace Between Authoring Document And Selected Document
    [Arguments]    ${frs_doc}    ${current_doc}    ${author_data}
    [Documentation]    It is used to Verify Trace Between Authoring Document And Selected Document
    Wait Until Element Is Not Visible    ${label.content.author.document.trace_matrix}    ${MEDIUM_WAIT}    Trace Matrix is visible after waiting for ${MEDIUM_WAIT} seconds
    Expand Document Under Spread View Tab    grvYDocument    ${frs_doc}
    Expand Document Under Spread View Tab    grvXDocument    ${current_doc}
    @{ref_list}    Split String    ${author_data}[TraceReferences]    |
    FOR    ${key}    IN    @{ref_list}
        @{list}    Split String    ${key}    =
        ${row_no}    Set Variable    ${list}[0]
        ${ref_no}    Set Variable    ${list}[1]
        ${label.content.author.document.trace_matrix.spread_view.newref_no}    Update Dynamic Values    ${label.content.author.document.trace_matrix.spread_view.ref_no}    ${row_no}    ${ref_no}
        Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.spread_view.newref_no}    ${LONG_WAIT}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.spread_view.newref_no}    ${LONG_WAIT}    ${ref_no} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Run Keyword And Continue On Failure    Scroll Element Into View    ${label.content.author.document.trace_matrix.spread_view.newref_no}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Expand Document Under Spread View Tab
    [Arguments]    ${table_id}    ${doc_id}
    [Documentation]    It is used to Expand Document Under Spread View Tab
    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}    Update Dynamic Value    ${icon.create_tracematrix.traceview.spreadview_tab.doc.expand}    ${doc_id}
    ${label.content.author.document.trace_matrix.spread_view.newpage_count}    Update Dynamic Value    ${label.content.author.document.trace_matrix.spread_view.page_count}    ${table_id}
    ${table_page_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.spread_view.newpage_count}    ${SHORT_WAIT}
    IF    '${table_page_status}'=='True'
        ${table_page_count}    Get Element Count    ${label.content.author.document.trace_matrix.spread_view.newpage_count}
        FOR    ${key}    IN RANGE    1    ${table_page_count}
            ${index}    Evaluate    ${key}+1
            ${index}    Convert To String    ${index}
            ${doc_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}    ${SHORT_WAIT}
            IF    '${doc_status}'=='True'
                Scroll Till Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
                wait until time    1
                Click Element In VLMS    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
                Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}
                BREAK
            ELSE
                ${label.content.author.document.trace_matrix.spread_view.table.newpage_no}    Update Dynamic Values    ${label.content.author.document.trace_matrix.spread_view.table.page_no}    ${table_id}    ${index}
                Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.spread_view.table.newpage_no}    ${LONG_WAIT}
                Click Element In VLMS    ${label.content.author.document.trace_matrix.spread_view.table.newpage_no}
                Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}
            END
        END
        Wait Until Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}    ${SHORT_WAIT}    ${doc_id} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ELSE IF    '${table_page_status}'=='False'
        Wait Until Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}    ${SHORT_WAIT}    ${doc_id} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Scroll Till Element Is Visible    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
        Click Element In VLMS    ${icon.create_tracematrix.traceview.spreadview_tab.doc.newexpand}
        Wait Till Loading Icon Is Invisible    ${label.content.author.document.trace_matrix}
    END

Navigate To Testing Coverage
    [Documentation]    It is used to navigate to "View of Testing Coverage" in trace matrix
    Scroll Till Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases}

Enter Details In Uncovered Test Cases
    [Arguments]    ${author_document_details}
    [Documentation]    It is used to enter details in uncovered test cases in trace matrix
    Wait Until Element Is Visible    ${dropdown.content.aythor.document.trace_matrix.test_cases.document_status}    ${MEDIUM_WAIT}
    Select From List By Label    ${dropdown.content.aythor.document.trace_matrix.test_cases.document_status}    ${author_document_details}[DocumentStatus]
    Select Value From Dropdown    TypeOfCoverage    ${author_document_details}[TypeOfCoverage]
    Select Last Value From Dropdown    YDocument

Verify Uncovered Test Cases From Trace Matrix
    [Arguments]    ${document_id}    ${uncovered_tc_list}
    [Documentation]    It is used to Verify uncovered test cases in trace matrix
    ${label.content.author.document.trace_matrix.test_cases.newexcel_part}    Update Dynamic Value    ${label.content.author.document.trace_matrix.test_cases.excel_part}    ${document_id}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.author.document.trace_matrix.test_cases.newexcel_part}    ${MEDIUM_WAIT}    ${document_id} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}' == 'True'
        @{table_list}    Split String    ${uncovered_tc_list}    |
        FOR    ${key}    IN    @{table_list}
            @{list}    Split String    ${key}    =
            ${table_no}    Set Variable    ${list}[0]
            ${require_list}    Set Variable    ${list}[1]
            @{uncovered_req_list}    Split String    ${require_list}    ,
            ${label.content.author.document.uncovered_tcs.newtable_no}    Update Dynamic Value    ${label.content.author.document.uncovered_tcs.table_no}    ${table_no}
            Wait Until Element Is Visible    ${label.content.author.document.uncovered_tcs.newtable_no}    ${MEDIUM_WAIT}    ${table_no} is not visible after waiting for ${MEDIUM_WAIT} seconds
            Scroll Element Into View    ${label.content.author.document.uncovered_tcs.newtable_no}
            Wait Until Time    2
            Click Element In VLMS    ${label.content.author.document.uncovered_tcs.newtable_no}
            FOR    ${key}    IN    @{uncovered_req_list}
                ${label.content.author.document.uncovered_tcs.newtable.req}    Update Dynamic Value    ${label.content.author.document.uncovered_tcs.table.req}    ${key}
                Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.uncovered_tcs.newtable.req}    ${SHORT_WAIT}    ${key} is not visible after waiting for ${SHORT_WAIT} seconds
                Run Keyword And Continue On Failure    Scroll Element Into View    ${label.content.author.document.uncovered_tcs.newtable.req}
            END
        END
    END
    Unselect Frame
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept Document And Accept The Popup
    [Arguments]    ${message}
    [Documentation]    This keyword will accept the document and handle success popup
    ${status}    Click Accept Button And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${status}'=='True'
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    END

Approve Document In Trace Deliverable
    [Arguments]    ${author_document_data}    ${username}    ${password}    ${approved_data}=None
    [Documentation]    Approve the document
    IF    '${author_document_data}[AddAttachment]' == 'Approve'
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_document_data}    Select Value For Radio Button    Approves?    ${author_document_data}[ConfirmRoute]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${author_document_data}    Enter Comments/Description    txtComments    ${author_document_data}[Comments]
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    'Button' in ${author_document_data}    Select Submit/Reset Button    ${author_document_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${logged_user}    ${date_time}    Handle Electronic Sign    ${username}    ${password}    ${author_document_data}[Button]
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    IF    '${author_document_data}[ConfirmRoute]'=='rdoApprovalYes'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Approved
        Verify String Should Be Equal    ${actual_msg}    ${EXP_SUCCESS_MSG}
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Create Multiple Tasks And Verify Success Message
    # robocop: disable=unused-variable
    [Arguments]    ${count}    ${initiate_data}
    [Documentation]    This keyword will Create One or Multiple Tasks For Existing Entity and Verify success message
    FOR    ${key}    IN RANGE    0    ${count}
        Initiate Authoring Task    ${initiate_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Success Message    ${initiate_data}[Message]    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Verify Column Values Are Sorted In Entity Details Table
    [Arguments]    ${column}
    [Documentation]    Verify All Column Values Are Sorted out In Entity view Details Page
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${count}    Get Element Count    ${label.view_icon.table.row}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{list}    Create List
    FOR    ${index}    IN RANGE    1    ${count}+1
        ${value}    Get Text    (${label.view_icon.table.row})[${index}]//td[${column}]
        Append To List    ${list}    ${value}
    END
    ${actual_list}    Copy List    ${list}
    Sort List    ${list}
    Run Keyword And Continue On Failure    Lists Should Be Equal    ${list}    ${actual_list}
    # Log Actual And Expected Results    ${actual_list} list is sorted    ${list} list should be sorted

Delete Selected Task
    [Documentation]    This Keyword will select Task from initiated section and Delete it.
    Select The Section    Initiated
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.content.assign.document.initiated.task_id}    ${MEDIUM_WAIT}    Task id dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.content.assign.document.initiated.task_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.content.author.doc.initiated.tasks}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.content.author.doc.initiated.tasks}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.initiated.tasks.del}
    Enter Comments/Description    val1_txtReason    Remove
    Select Submit/Reset Button    TermYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Document From WIP Documents
    [Arguments]    ${document_number}
    [Documentation]    It is used to Select Document From WIP Documents
    Navigate To Module Tab    Content    Edit    Document    Document to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select The Section    WIP Documents
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Document From WIP External Documents
    [Arguments]    ${document_number}
    [Documentation]    It is used to Select Document From WIP Documents
    Navigate To Module Tab    Content    Edit    External Document    Select Document to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Document    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Search And Select The Document
    [Arguments]    ${document_number}
    [Documentation]    It is used to Search And Select The Document and select it from the section
    Search And Select The Value From The Section    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}

Select Approvers/Reviewers From Group
    [Arguments]    ${workflow_table}    ${grid_list}
    [Documentation]    Select Approvers/Reviewers From Group in WorkFlow
    ${dropdown.content.edit_doc.workflow_table.newgroup}    Update Dynamic Value    ${dropdown.content.edit_doc.workflow_table.group}    ${workflow_table}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.content.edit_doc.workflow_table.newgroup}    ${MEDIUM_WAIT}    ${workflow_table} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${dropdown.content.edit_doc.workflow_table.newgroup}
    Click Element In VLMS    ${dropdown.content.edit_doc.workflow_table.newgroup}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.content.document.workflow.group_plus}    ${MEDIUM_WAIT}    Group plus icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content.document.workflow.group_plus}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.content.edit_doc.group_header}    ${MEDIUM_WAIT}    Group checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.content.edit_doc.group_header}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Users From Group    ${grid_list}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.assign.document.approver.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Users From Group
    [Arguments]    ${grid_list}
    [Documentation]    It is used to select users from Group
    @{list}    Split String    ${grid_list}    |
    FOR    ${key}    IN    @{list}
        ${checkbox.content.edit_doc.group.newuser}    Update Dynamic Value    ${checkbox.content.edit_doc.group.user}    ${key}
        Wait Until Element Is Visible    ${checkbox.content.edit_doc.group.newuser}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${checkbox.content.edit_doc.group.newuser}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Route Back To Author
    [Arguments]    ${peer_review_data}
    [Documentation]    It is used to Route Back To Author
    IF    'Reviewers' in ${peer_review_data}    Select Approvers/Reviewers From Group    ReviewTable    ${REVIEWER}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteBack' in ${peer_review_data}    Select Value For Radio Button    Route    ${peer_review_data}[RouteBack]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Submit_Button}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.universal.submit}    ${SHORT_WAIT}
    IF    '${Submit_Button}'=='True'
        Scroll To Element    ${button.universal.submit}
        wait until time    1
        IF    'Comments' in ${peer_review_data}    Enter Text In Mandatory Fields    Comments    ${peer_review_data}[Comments]
    ELSE
        Scroll To Element    ${label.content.Assign_deliverables.Submit}
        wait until time    1
        Enter Comments with Contains ID    Comments    ${peer_review_data}[Comments]
    END
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    '${Submit_Button}'=='True'
        IF    'Button' in ${peer_review_data}    Select Submit/Reset Button    ${peer_review_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Element Is Visible     ${label.content.Assign_deliverables.Submit}    ${MEDIUM_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${peer_review_data}[RouteBack]'=='rbtnYes'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document authoring task ${doc_no} for ${entity_name} - ${entity_no} has been edited
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END

Route Back QSR To Author
    [Arguments]    ${peer_review_data}
    [Documentation]    It is used to Route Back To Author
    IF    'Reviewers' in ${peer_review_data}    Select Approvers/Reviewers From Group    ReviewTable    ${peer_review_data}[Reviewers]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteBack' in ${peer_review_data}    Select Value For Radio Button    Route    ${peer_review_data}[RouteBack]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Submit_Button}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.universal.submit}    ${SHORT_WAIT}
    IF    '${Submit_Button}'=='True'
        Scroll To Element    ${button.universal.submit}
        wait until time    1
        IF    'Comments' in ${peer_review_data}    Enter Text In Mandatory Fields    Comments    ${peer_review_data}[Comments]
    ELSE
        Scroll To Element    ${label.content.Assign_deliverables.Submit}
        wait until time    1
        Enter Comments with Contains ID    Comments    ${peer_review_data}[Comments]
    END
    # ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    # ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    # ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    # ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    '${Submit_Button}'=='True'
        IF    'Button' in ${peer_review_data}    Select Submit/Reset Button    ${peer_review_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Element Is Visible     ${label.content.Assign_deliverables.Submit}    ${MEDIUM_WAIT}
        Click Button In VLMS    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${peer_review_data}[RouteBack]'=='rbtnYes'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document authoring task ${doc_no} for ${entity_name} - ${entity_no} has been edited
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END    

Verify Document Is Edited
    [Arguments]    ${user_name}    ${user_password}    ${message}
    [Documentation]    It is used to Verify Document is Edited
    Handle Electronic Sign    ${user_name}    ${user_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    Verify String Should Be Equal    ${actual_msg}    ${message}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.success_alert.ok}    ${MEDIUM_WAIT}    Ok button is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.success_alert.ok}
    IF    '${status}' == 'False'    Javascript Click    ${button.success_alert.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Document Screen Is Opened
    [Arguments]    ${expected_doc_no}
    [Documentation]    This Keyword will Verify document screen is Opened
    ${actual_document_no}    Get Text    ${button.tab_title.document_id}
    Verify String Should Be Equal    ${actual_document_no}    ${expected_doc_no}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Navigate To Document And Click Verify Mapping
    [Arguments]    ${message}    ${page_title}    ${login_user}    ${login_password}
    [Documentation]    Navigate To Author Document And Click Verify Mapping
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    Click Element In VLMS    ${button.verify_mapping}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.electronic_sign.user}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Handle Electronic Sign    ${login_user}    ${login_password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Notification Popup    Auto mapping has been initiated    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Element In VLMS    ${button.verify_mapping}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    ${EXPECTED_MSG}    Set Variable    Table Mapping for ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been edited
    Set Test Variable    ${EXPECTED_MSG}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Document mapping in progress    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        # Log Actual And Expected Results    ${message} Is Displayed    ${message} Should be Displayed
        Verify Notification Popup    Document mapping in progress    val1_btnErrorAlertPopok
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Update Table Mapping
    [Arguments]    ${text}    ${login_user}    ${login_password}    ${value}
    [Documentation]    This keyword will check update in document auto mapping screen
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${checkbox.document.auto_mapping.include}    ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Checkbox Should Be Selected    ${checkbox.document.auto_mapping.include}
    IF    '${status}'=='False'    Click Element In VLMS    ${checkbox.document.auto_mapping.include}
    Document Auto Mapping For Multiple Fixes    ${text}    ${value}
    # Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Click Button In VLMS    Update
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit

Document Auto Mapping For Multiple Fixes
    [Arguments]    ${text}    ${col_types}
    [Documentation]    It is used to document auto mapping for multiple fixes
    ${link.document.auto_mapping.newfix/show}    Update Dynamic Value    ${link.document.auto_mapping.fix/show}    ${text}
    ${status}    Run Keyword And Return Status    Element Should Be Visible    ${link.document.auto_mapping.newfix/show}
    IF    '${status}'=='True'
        ${links_count}    Get Element Count    ${link.document.auto_mapping.newfix/show}
        ${column_types}    Set Variable    ${col_types}
        ${splitted_column_types}    Split String    ${column_types}    |
        FOR    ${link}    IN RANGE    0    ${links_count}
            ${updated_link}    Evaluate    ${link}+1
            ${fix_column_types}    Set Variable    ${splitted_column_types}[${link}]
            ${splitted_fix_column_types}    Split String    ${fix_column_types}    ,
            Click Element In VLMS    (${link.document.auto_mapping.newfix/show})[${updated_link}]
            Wait Until Element Is Visible    ${iframe.fix.table_header&type}    ${LONG_WAIT}
            Select Frame    ${iframe.fix.table_header&type}
            ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.auto_mapping.fix.column_type.select}
            IF    '${status}'=='True'
                ${webelements}    Get Element Count    ${dropdown.auto_mapping.fix.column_type.select}
                FOR    ${key}    IN RANGE    1    ${webelements}+1
                    ${updated_key}    Evaluate    ${key}-1
                    Wait Until Element Is Visible    ${dropdown.auto_mapping.fix.column_type.select}    ${MEDIUM_WAIT}
                    Click Element In VLMS    (${dropdown.auto_mapping.fix.column_type.select})[${key}]
                    ${label.auto_mapping.fix.column_type.select.newvalue}    Update Dynamic Value    (${label.auto_mapping.fix.column_type.select.value})[${key}]    ${splitted_fix_column_types}[${updated_key}]
                    Click Element In VLMS    ${label.auto_mapping.fix.column_type.select.newvalue}
                END
            END
            Click Button In VLMS    Submit
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
            Verify Success Message    Mapping Keyword has been created    btnMessageOkMap
        END
    END

Verify Audit Trail And Activities
    [Arguments]    ${value}    ${author_data}
    [Documentation]    Verify Audit Trail And Activities
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Element Into View    ${label.add_info.audit_trail.reviewer}
    Wait Until Element Is Visible    ${label.add_info.audit_trail.reviewer}    ${MEDIUM_WAIT}
    # ${label.document.add_info.audit_trail.activity}    Update Dynamic Value    ${label.module.tab.content.page}    ${value}
    # Scroll To Element    ${label.document.add_info.audit_trail.activity}
    # Wait Until Element Is Visible    ${label.document.add_info.audit_trail.activity}    ${MEDIUM_WAIT}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Click Element In VLMS    ${label.document.add_info.audit_trail.activity}
    Click Button In Vlms    View More
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.document.audit_trail.pagination}    ${MEDIUM_WAIT}    Pagination is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${pages_count}    Get Element Count    ${label.content.author.document.audit_trail.pagination}
    ${index}    Set Variable    2
    @{activities}    Split String    ${author_data}[AuditActivities]    |
    FOR    ${key}    IN    @{activities}
        Log    ${AUDIT_TRAIL_USERS}
        Log    ${AUDIT_TRAIL_DATES}
        ${activity_user}    Get From Dictionary    ${AUDIT_TRAIL_USERS}    ${key}
        ${activity_date}    Get From Dictionary    ${AUDIT_TRAIL_DATES}    ${key}
        @{list}    Split String    ${key}    ^
        ${activity}    Set Variable    ${list}[0]
        ${label.content.author.document.audit_trail.activity.completed_by.newuser_date}    Update Dynamic Values    ${label.content.author.document.audit_trail.activity.completed_by.user_date}    ${activity}    ${activity_user}    ${activity_date}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.author.document.audit_trail.activity.completed_by.newuser_date}    ${SHORT_WAIT}    ${activity} by ${activity_user} on ${activity_date} is not visible after waiting for ${SHORT_WAIT} seconds
        IF    '${status}'=='False'
            ${index}    Convert To String    ${index}
            IF    ${index}<=${pages_count}
                ${label.content.author.document.audit_trail.newpage_number}    Update Dynamic Value    ${label.content.author.document.audit_trail.page_number}    ${index}
                Wait Until Element Is Visible    ${label.content.author.document.audit_trail.newpage_number}    ${MEDIUM_WAIT}    Page number is not visible after waiting for ${MEDIUM_WAIT} seconds
                Click Element In VLMS    ${label.content.author.document.audit_trail.newpage_number}
            END
            Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.content.author.document.audit_trail.activity.completed_by.newuser_date}    ${SHORT_WAIT}    ${activity} by ${activity_user} on ${activity_date} is not visible after waiting for ${SHORT_WAIT} seconds
            ${index}    Evaluate    ${index}+1
        END
        # Log Actual And Expected Results    "${activity}" by ${activity_user} on ${activity_date} is Displayed    "${activity}" by ${activity_user} on ${activity_date} should be Displayed
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Review And Edit Document
    [Arguments]    ${message}    ${comment}    ${text_message}
    [Documentation]    This Keyword is used to Review And Edit Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.document.edit}
    IF    '${status}'=='True'
        Click Button In VLMS    Edit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
        Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Down In Document    40
    ${EDITED_DOC_DATA}    Get Unique Test Data    ReviewUNIQUE
    Set Suite Variable    ${EDITED_DOC_DATA}
    Edit Document In Vlms    ${EDITED_DOC_DATA}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Navigate To Comments And Comment In Document    ${comment}
    Navigate To Chat Box And Enter Text    ${text_message}
    Click Button In VLMS    Save Draft
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Document Saved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Reply To The Reviewer Comments
    [Arguments]    ${comment}    ${text_message}
    [Documentation]    This Keyword is used to Verify the comments from reviewer and add reply
    Select Edit/SaveDraft Button    Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Down In Document    40
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Navigate To Left Menu In Document    comments
    Wait Until Element Is Visible    (${label.document.recent_added_comment})[1]    ${MEDIUM_WAIT}    Added Comment is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Element Should Contain    (${label.document.recent_added_comment})[1]    ${comment}
    Wait Until Element Is Visible    ${label.document.comment.add_reply}    ${MEDIUM_WAIT}    Add Reply is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.document.comment.add_reply}
    Wait Until Element Is Visible    ${textbox.document.add_reply}    ${MEDIUM_WAIT}    Reply textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Input Text    ${textbox.document.add_reply}    Done
    Click Element In VLMS    ${button.document.add_reply.reply_button}
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Navigate To Chat Box And Enter Text    ${text_message}
    Click Button In VLMS    Save Draft
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Notification Popup    Document Saved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Attachments
    [Documentation]    This Keyword is used to Add Attachments
    Navigate To Page Title Tab    Attachments
    Wait Until Element Is Visible    ${link.document.attachments.add}    ${MEDIUM_WAIT}    Add link is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${link.document.attachments.add}
    Wait Until Time    1
    Click Element In VLMS    ${link.document.attachments.add}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${textbox.Attachment.Title}    ${MEDIUM_WAIT}
    Input Text    ${textbox.Attachment.Title}    Attach File
    Wait Until Time    2
    Choose File    ${textbox.attachments.browse.input}    ${IMAGE_FOLDER}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Wait Until Element Is Visible    ${button.document.add_attachments.upload}    ${MEDIUM_WAIT}    Upload button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.document.add_attachments.upload}

Verify Success Message For Attachments
    [Documentation]    This Keyword will Verify success message for add attachements and close the screen.
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Navigation Buttons In Screen    Close
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Expand Tree View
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
            ${icon.inventory.tree_view.newplus}    Update Dynamic Value    ${icon.inventory.tree_view.plus.entity}    ${entity_nme}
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

Expand Tree View In Maintain Trace
    [Arguments]    ${locator}    ${tree_view}    ${entity_nme}
    [Documentation]    Is is used to expand the tree view
    @{splitted_tree_view}    Split String    ${tree_view}    ,
    ${tree_view_count}    Get Length    ${splitted_tree_view}
    FOR    ${key}    IN RANGE    0    ${tree_view_count}
        IF    '${splitted_tree_view}[${key}]'=='$'
            ${icon.inventory.tree_view.newplus}    Update Dynamic Value    ${icon.inventory.tree_view.plus.entity}    ${entity_nme}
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

Verify Document Approved Status
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Click Button In VLMS    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.home.inventory_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.entity.approved_status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Get Text    ${label.home.inventory.entity.approved_status}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Enter Details In Assign Document Authoring
    [Arguments]    ${assign_document_data}
    [Documentation]    It is used to enter details in assign document authoring page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
    IF    'SelectEffectiveDate' in ${assign_document_data}    Select Value From Dropdown    ddlEffectDt    ${assign_document_data}[SelectEffectiveDate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EntityNames' in ${assign_document_data}    Include Additional Entities    ${assign_document_data}[EntityNames]    ${assign_document_data}[BindAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EnableDecisionTree' in ${assign_document_data}    Enable/Disable Decision Tree Action    ${assign_document_data}[EnableDecisionTree]    ${assign_document_data}[SelectDecisionTree]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${assign_document_data}    Choose Assignee Type    ${assign_document_data}[Assignment]    ${assign_document_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${assign_document_data}    Select Work Flow    ${assign_document_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel1' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl02_ddlS    ${assign_document_data}[SerialorParallel1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel2' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl03_ddlS    ${assign_document_data}[SerialorParallel2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${assign_document_data}[Assignment]'!='assignMe'
        ${EXPECTED_MSG}    Set Variable    ${CONTENT_TYPE} document authoring task ${DOC_NO} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to ${assign_document_data}[AssignTo]
        Set Test Variable    ${EXPECTED_MSG}
    END
    RETURN    ${DOC_NO}

Verify Document Notification Popup
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify notification popup and click ok/cancel button
    ${label.notification.newmessage}    Update Dynamic Value    ${label.notification.message}    ${message}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.notification.newmessage}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        # Log Actual And Expected Results    ${message}    ${message}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create External Document
    [Documentation]    This keyword is used to navigate to the upload document authored externally page
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Get Entity ID
    [Documentation]    This keyword is used to get the entity type id
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.system.create.entity}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_entity_id}    Get Text    ${label.system.create.entity_code}
    ${updated_entity_id}    Remove String    ${actual_entity_id}    <    >
    ${ENTITY_ID}    Set Variable    ${updated_entity_id}
    Set Suite Variable    ${ENTITY_ID}
    Set Global Variable    ${ENTITY_ID}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Enter Details And Submit In Upload Document Authored Externally
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details in author external document and submit
    IF    'AuthoringFor' in ${content_author_data}    Select Value For Radio Button    DevFor    ${content_author_data}[AuthoringFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${content_author_data}    Select Value For Radio Button    DocType    ${content_author_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FolderName' in ${content_author_data}    Select Value From Dropdown    ddlListSiteFolder    ${content_author_data}[FolderName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${content_author_data}
        Select Entity    ${content_author_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Select Entity    ${ENTITY}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_author_data}[TaskType]'=='rbtRevision'
      Select Value From Dropdown with first value    ddDocument
      Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Get Entity ID
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'InitiateAs' in ${content_author_data}    Select Value For Radio Button    DeliverableType    ${content_author_data}[InitiateAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    Description    ${content_author_data}[Description]
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'CCRNo.' in ${content_author_data}    Enter Text In Mandatory Fields    ChreqNo    ${content_author_data}[CCRNo.]
    IF    'DocumentMetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[DocumentMetadataForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SaveDraft' in ${content_author_data}
        Click Button In VLMS    Save Draft
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Saved External Document Success Message    ${content_author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        RETURN
    END
    IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}
        Select Value From Dropdown    ddlUserType    ${content_author_data}[RouteFor]
        IF    '${content_author_data}[RouteFor]'=='Peer Review'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${content_author_data}[Tenure]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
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
    Verify Saved External Document Success Message    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Upload External Document And Verify Success Message
    [Arguments]    ${file_name}
    [Documentation]    This keyword is used to upload external document and Verify the success message
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Choose File    ${textbox.attachments.browse.input}    ${EXECDIR}\\ImportFiles\\${file_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Entity
    [Arguments]    ${entity}
    [Documentation]    This keyword is used to search entity
    Select Value From Table Dropdown    ${entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.external_document.entity}
    ${entity}    Get Text    ${label.content.author.external_document.entity}
    ${splitted_entity}    Split String    ${entity}
    ${ENTITY_NAME}    Set Variable    ${splitted_entity}[0]
    Set Suite Variable    ${ENTITY_NAME}
    ${actual_entity_number}    Get Text    ${label.content.author.external_document.entity_number}
    ${ENTITY_NUMBER}    Set Variable    ${actual_entity_number}
    Set Suite Variable    ${ENTITY_NUMBER}
    ${EXPECTED_ENTITY_NAME}    Set Variable    ${ENTITY_NAME} - ${ENTITY_NUMBER}
    Set Suite Variable    ${EXPECTED_ENTITY_NAME}

Select Original Author
    [Arguments]    ${content_author_data}
    [Documentation]    This keyword is used to select original author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'OriginalAuthor' in ${content_author_data}    Select Value For Radio Button    OAcheck    ${content_author_data}[OriginalAuthor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AssignAuthorAs' in ${content_author_data}    Select Value From Dropdown    ddAssignInternalAuthor    ${content_author_data}[AssignAuthorAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FirstName' in ${content_author_data}    Enter Text In Mandatory Fields    OAExtFName    ${content_author_data}[FirstName]
    IF    'LastName' in ${content_author_data}    Enter Text In Mandatory Fields    OAExtLName    ${content_author_data}[LastName]
    IF    'Department' in ${content_author_data}    Enter Text In Mandatory Fields    OAExtDepartment    ${content_author_data}[Department]
    IF    'Title' in ${content_author_data}    Enter Text In Mandatory Fields    OAExtTitle    ${content_author_data}[Title]

Verify Entity
    [Arguments]    ${username}    ${password}    ${content_author_data}
    [Documentation]    This keyword is used Verify created entity
    IF    '${content_author_data}[ApprovalRequired]'=='rdoAppYes' or '${content_author_data}[ApprovalRequired]'=='rdoYes'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${content_author_data}[ContentType] document ${ENTITY_ID} for ${expected_entity_name} has been routed for ${content_author_data}[RouteFor]
    ELSE IF    '${content_author_data}[ApprovalRequired]'=='rdoAppNo' or '${content_author_data}[ApprovalRequired]'=='rdoNo'
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${content_author_data}[ContentType] document ${ENTITY_ID} for ${expected_entity_name} has been approved
    END

Verify Saved External Document Success Message
    [Arguments]    ${content_author_data}
    [Documentation]    It is used to verify the saved external document alert
    IF    '${content_author_data}[FileType]'=='PDF'
        ${PDF_DOCUMENT_NO}    Set Variable    ${ENTITY_ID}
        Set Suite Variable    ${PDF_DOCUMENT_NO}
        ${SAVED_SUCCESS_MESSAGE}    Set Variable    ${content_author_data}[ContentType] document ${PDF_DOCUMENT_NO} for ${ENTITY_NAME} - ${ENTITY_NUMBER} has been saved
        Set Suite Variable    ${SAVED_SUCCESS_MESSAGE}
    ELSE IF    '${content_author_data}[FileType]'=='EXCEL'
        ${EXCEL_DOCUMENT_NO}    Set Variable    ${ENTITY_ID}
        Set Suite Variable    ${EXCEL_DOCUMENT_NO}
        ${SAVED_SUCCESS_MESSAGE}    Set Variable    ${content_author_data}[ContentType] document ${EXCEL_DOCUMENT_NO} for ${ENTITY_NAME} - ${ENTITY_NUMBER} has been saved
        Set Suite Variable    ${SAVED_SUCCESS_MESSAGE}
    ELSE IF    '${content_author_data}[FileType]'=='WORD'
        ${WORD_DOCUMENT_NO}    Set Variable    ${ENTITY_ID}
        Set Suite Variable    ${WORD_DOCUMENT_NO}
        ${SAVED_SUCCESS_MESSAGE}    Set Variable    ${content_author_data}[ContentType] document ${WORD_DOCUMENT_NO} for ${ENTITY_NAME} - ${ENTITY_NUMBER} has been saved
        Set Suite Variable    ${SAVED_SUCCESS_MESSAGE}
    END
    #Verify Notification Popup    ${SAVED_SUCCESS_MESSAGE}    btnMessageOk
    Verify Notification Popup in External Document     ${SAVED_SUCCESS_MESSAGE}    MessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}


 Verify Saved PDF External Document Success Message
    [Arguments]    ${content_author_data}
    [Documentation]    It is used to verify the saved external document alert
    IF    '${content_author_data}[FileType]'=='PDF'
        ${PDF_DOCUMENT_NO}    Set Variable    ${ENTITY_ID}
        Set Suite Variable    ${PDF_DOCUMENT_NO}
        ${SAVED_SUCCESS_MESSAGE}    Set Variable    ${content_author_data}[ContentType] document ${PDF_DOCUMENT_NO} for ${ENTITY_NAME} - ${ENTITY_NUMBER} has been saved
        Set Suite Variable    ${SAVED_SUCCESS_MESSAGE}
    END
    Verify Notification Popup    ${SAVED_SUCCESS_MESSAGE}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
   

Verify Author Is Assigned For Document Authoring
    [Arguments]    ${assign_document_data}    ${option}
    [Documentation]    This will Verify document is assigned, store document number & Handle Notification pop-up by clicking with Ok or Home button
    Wait Until Element Is Visible    ${label.notification_popup}    ${MEDIUM_WAIT}    Notification pop-up is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.notification.doc_no}    ${MEDIUM_WAIT}    Document number is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${document_number}    Get Text    ${label.notification.doc_no}
    Verify String Should Be Equal    ${doc_no}    ${document_number}
    Wait Until Element Is Visible    ${label.assign_doc.submit.popup.message}
    ${actual_msg}    Get Text    ${label.assign_doc.submit.popup.message}
    Log    ${actual_msg}
    IF    '${assign_document_data}[Assignment]'=='assignMe'
        @{list}    Split String    ${loggedin_user}    -
        ${assigned_user}    Set Variable    ${list}[0]
        ${assigned_user}    Replace String    ${assigned_user}    ${SPACE}\[    ${EMPTY}\[
        ${assigned_user1}    Strip String    ${assigned_user}
        ${EXPECTED_MSG1}    Set Variable    ${content_type} document authoring task ${doc_no} for ${entity_name} - ${entity_no} has been Assigned to ${assigned_user1}
        Verify String Should Be Equal    ${EXPECTED_MSG1}    ${actual_msg}
    END
    IF    '${assign_document_data}[Assignment]'!='assignMe'    Verify String Should Be Equal    ${actual_msg}    ${EXPECTED_MSG}
    # ${DOCUMENT_NO}    Set Variable    ${doc_no}
    # Set Suite Variable    ${DOCUMENT_NO}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    '${option}'=='Ok'
        Click Element In VLMS    ${button.notification_popup.ok}
    ELSE IF    '${option}'=='Home'
        Click Element In VLMS    ${button.notification_popup.home}
        Unselect Frame
        Wait Until Element Is Visible    ${label.home.task_list}    ${MEDIUM_WAIT}
    END
    # RETURN    ${DOCUMENT_NO}

Navigate To Document Mapping Screen
    [Documentation]    It is used to navigate to the Document mapping screen
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Verify Mapping
    Wait Until Element Is Visible    ${button.submit.universal}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Select Frame    ${iframe.library_frame.screen}

Enter Details In Document Mapping
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    It used to enter all details in document mapping screen
    Select Value From Dropdown    ddlWorkSheet    ${content_author_data}[SheetName]
    Unselect Frame
    Wait Until Progressbar    ${LONG_WAIT}
    Unselect Frame
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${textbox.content.author.external_document.mapping.row_start}    ${MEDIUM_WAIT}
    Wait Until Element Clickable    ${textbox.content.author.external_document.mapping.row_start}
    Input Text    ${textbox.content.author.external_document.mapping.row_start}    ${content_author_data}[RowStart]
    Wait Until Element Is Visible    ${textbox.content.author.external_document.mapping.row_end}
    Input Text    ${textbox.content.author.external_document.mapping.row_end}    ${content_author_data}[RowEnd]
    Input Text    ${textbox.content.author.external_document.mapping.col_start}    ${content_author_data}[ColStart]
    Wait Until Element Is Visible    ${textbox.content.author.external_document.mapping.col_end}
    Input Text    ${textbox.content.author.external_document.mapping.col_end}    ${content_author_data}[ColEnd]
    Click Button In VLMS    Map
    Select Column Types    ${content_author_data}[FileType]    ${content_author_data}[ColumnTypes]    None
    Verify Confirmation Popup    ${content_author_data}[SheetName] Excel Mapping has been saved    btnMessageOk
    Click Button In VLMS    Submit
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    Initiate

Select Column Types
    [Arguments]    ${file_type}    ${column_types}    ${select_property}
    [Documentation]    It is used to select different column types in document mapping screen
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    FOR    ${key}    IN RANGE    0    ${splitted_column_types_count}
        ${updated_key}    Evaluate    ${key}+2
        IF    '${file_type}'=='EXCEL'
            ${updated_key1}    Evaluate    "${updated_key}".zfill(2)
            ${dropdown.content.author.external_document.mapping.excel.newcol_type}    Update Dynamic Value    ${dropdown.content.author.external_document.mapping.excel.col_type}    ${updated_key1}
            Wait Until Element Is Visible    ${dropdown.content.author.external_document.mapping.excel.newcol_type}    ${MEDIUM_WAIT}
            Select From List By Label    ${dropdown.content.author.external_document.mapping.excel.newcol_type}    ${splitted_column_types}[${key}]
        ELSE IF    '${file_type}'=='PDF'
            ${updated_key}    Evaluate    ${key}+1
            Select From List By Label    (${dropdown.content.author.external_document.mapping.pdf.col_type})[${updated_key}]    ${splitted_column_types}[${key}]
            IF    '${splitted_column_types}[${key}]'=='Dropdown Result'
                Select Properties    ${updated_key}    ${select_property}
            END
        END
    END
    IF    '${file_type}'=='EXCEL'    Click Button In VLMS    Save Map

Select Properties
    [Arguments]    ${key}    ${select_properties}
    [Documentation]    It is used to select properties for column types
    Click Element In VLMS    (${label.content.author.external_document.pdf.col_type.setting})[${key}]
    ${splitted_select_properties}    Split String    ${select_properties}    ,
    ${splitted_select_properties_count}    Get Length    ${splitted_select_properties}
    FOR    ${property}    IN RANGE    0    ${splitted_select_properties_count}
        ${checkbox.content.author.external_document.pdf.col_type.newsetting}    Update Dynamic Value    ${checkbox.content.author.external_document.pdf.col_type.setting}    ${splitted_select_properties}[${property}]
        Select Checkbox    ${checkbox.content.author.external_document.pdf.col_type.newsetting}
    END
    Click Element In VLMS    ${button.content.author.external_document.pdf.col_type.setting.save}

Submit Upload Document Authored Externally
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    It is used to submit the uploaded document authored externally
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${checkbox.content.author.doc.confirm_routing}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${SUCCESS_MESSAGE}    Set Variable    ${content_author_data}[ContentType] document ${ENTITY_ID} for ${ENTITY_NAME} - ${ENTITY_NUMBER} has been Approved
    Set Suite Variable    ${SUCCESS_MESSAGE}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    Route for Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Map And Verify Table Properties
    [Arguments]    ${content_author_data}    ${no_of_rows}
    [Documentation]    It is used to map and verify the table properties
    Map Tables    ${content_author_data}    ${no_of_rows}
    Enter And Verify Document Cell Properties    ${no_of_rows}    ${content_author_data}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.framecontent}    ${LONG_WAIT}
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Map Tables
    [Arguments]    ${excel_mapping_data}    ${row_nos}
    [Documentation]    It is used to select column types and properties to map table
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Select Frame    ${iframe.content.document_frame}
    Wait Until Element Is Visible    ${label.content.author.external_document.pdf.map_tables}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.author.external_document.pdf.map_tables}
    Wait Until Element Is Visible    ${button.content.author.external_document.pdf.page}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.external_document.pdf.page}
    Wait Until Element Is Visible    ${label.content.author.external_document.pdf.map_tables.circle_blue}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.author.external_document.pdf.map_tables.circle_blue}
    Select Column Types    ${excel_mapping_data}[FileType]    ${excel_mapping_data}[ColumnTypes]    ${excel_mapping_data}[SelectProperties]
    Click Button In VLMS    Submit
    Wait Until Element Is Visible    ${label.content.pdf.execution.table.header}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.pdf.execution.table.header}
    Wait Until Element Is Visible    ${label.content.author.external_document.pdf.map_tables.circle_green}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Verify Result Column Type In PDF Document    ${row_nos}

Verify Result Column Type In PDF Document
    [Arguments]    ${no_of_rows}
    [Documentation]    It is used to verify the selected column type in table for dropdown
    FOR    ${row}    IN RANGE    1    ${no_of_rows}+1
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    (${dropdown.content.author.external_document.pdf.table_result})[${row}]    ${MEDIUM_WAIT}    Select dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Enter And Verify Document Cell Properties
    [Arguments]    ${no_of_rows}    ${content_author_data}
    [Documentation]    It is used to enter and verify document cell properties in the right side table
    ${column_textbox_values}    Set Variable    ${content_author_data}[TextboxProperties]
    ${splitted_column_textbox_values}    Split String    ${column_textbox_values}    ,
    ${column_checkbox_values}    Set Variable    ${content_author_data}[TextboxCheckboxProprties]
    ${splitted_column_checkbox_values}    Split String    ${column_checkbox_values}    |
    ${column_dropdown_textbox_values}    Set Variable    ${content_author_data}[DropdownTextboxProperties]
    ${splitted_dropdown_textbox_types}    Split String    ${column_dropdown_textbox_values}    ,
    ${column_types}    Set Variable    ${content_author_data}[ColumnTypes]
    ${splitted_column_types}    Split String    ${column_types}    ,
    ${splitted_column_types_count}    Get Length    ${splitted_column_types}
    ${col_count}    Evaluate    ${no_of_rows}*(${splitted_column_types_count}-1)
    FOR    ${key}    IN RANGE    0    ${col_count}
        ${updated_key}    Evaluate    ${key}+1
        Wait Until Element Is Visible    (${textbox.execution.execute.electronic_execution.table.cell})[${updated_key}]    ${LONG_WAIT}
        Wait Until Time    2
        Double Click Element    (${textbox.execution.execute.electronic_execution.table.cell})[${updated_key}]
        Enter Textbox Properties    ${splitted_column_textbox_values}[${key}]    ${splitted_column_checkbox_values}[${key}]
        IF    ${updated_key}>(${splitted_column_types_count}-1)
            ${updated_key}    Evaluate    ${updated_key}+1
            ${actual_textbox_value}    Get Text By Using Javascript    (${label.execution.execute.electronic_execution.table.cell})[${updated_key}]
            Verify String Should Be Equal    ${splitted_column_textbox_values}[${key}]    ${actual_textbox_value}
        ELSE
            ${actual_textbox_value}    Get Text By Using Javascript    (${label.execution.execute.electronic_execution.table.cell})[${updated_key}]
            Verify String Should Be Equal    ${splitted_column_textbox_values}[${key}]    ${actual_textbox_value}
        END
    END
    FOR    ${row}    IN RANGE    0    ${no_of_rows}
        ${updated_row}    Evaluate    ${row}+1
        Wait Until Time    2
        Double Click Element    (${dropdown.execution.execute.electronic_execution.table.cell})[${updated_row}]
        Enter Dropdown Properties    ${splitted_dropdown_textbox_types}[${row}]    ${content_author_data}[DropdownCheckboxProprties]
        ${updated_key}    Evaluate    ${updated_row}*${splitted_column_types_count}
        ${actual_textbox_value}    Get Text By Using Javascript    (${label.execution.execute.electronic_execution.table.cell})[${updated_key}]
        Verify String Should Be Equal    ${splitted_dropdown_textbox_types}[${row}]    ${actual_textbox_value}
    END

Enter Textbox Properties
    [Arguments]    ${textbox_value}    ${checkbox_values}
    [Documentation]    It used to enter one cell textbox properties
    Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.table.cell.name}    ${MEDIUM_WAIT}    Name textbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    Input Text    ${textbox.execution.execute.electronic_execution.table.cell.name}    ${textbox_value}
    Input Text    ${textbox.execution.execute.electronic_execution.table.cell.tooltip}    ${textbox_value}
    Input Text    ${textbox.execution.execute.electronic_execution.table.cell.value}    ${textbox_value}
    ${checkbox.execution.execute.electronic_execution.newtextbox_properties}    Update Dynamic Value    ${checkbox.execution.execute.electronic_execution.textbox_properties}    ${checkbox_values}
    Wait Until Element Clickable    ${checkbox.execution.execute.electronic_execution.newtextbox_properties}
    Click Element In VLMS    ${checkbox.execution.execute.electronic_execution.newtextbox_properties}
    Click Button    ${button.execution.execute.electronic_execution.textbox_properties.ok}

Enter Dropdown Properties
    [Arguments]    ${textbox_value}    ${checkbox_values}
    [Documentation]    It used to enter one cell dropdown textbox properties
    Wait Until Element Is Visible    ${textbox.execution.execute.electronic_execution.table.cell.name}    ${MEDIUM_WAIT}
    Input Text    ${textbox.execution.execute.electronic_execution.table.cell.name}    ${textbox_value}
    Input Text    ${textbox.execution.execute.electronic_execution.table.cell.tooltip}    ${textbox_value}
    ${checkbox_values}    Set Variable    ${checkbox_values}
    ${splitted_checkbox_values}    Split String    ${checkbox_values}    ,
    FOR    ${checkbox_value}    IN    @{splitted_checkbox_values}
        ${checkbox.execution.execute.electronic_execution.newtextbox_properties}    Update Dynamic Value    ${checkbox.execution.execute.electronic_execution.textbox_properties}    ${checkbox_value}
        Click Element In VLMS    ${checkbox.execution.execute.electronic_execution.newtextbox_properties}
    END
    Click Button    ${button.execution.execute.electronic_execution.textbox_properties.ok}
    Wait Until Time    2

Accept/Reject Review Changes
    [Arguments]    ${tab}    ${dropdown_name}    ${option}
    [Documentation]    It used to Accept/Reject Review Changes in a Document
    Navigate To Page Title Tab    ${tab}
    Select Frame    ${iframe.content.document_frame}
    Select Frame    ${iframe.content.document.frame_editor}
    Wait Until Element Is Visible    ${label.content.author.document.review_changes_popup}    ${MEDIUM_WAIT}    Review Changes is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content.author.document.review_changes_popup.next}
    ${dropdown.content.author.document.review_changes_popup.newdropdown_id}    Update Dynamic Value    ${dropdown.content.author.document.review_changes_popup.dropdown_id}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.content.author.document.review_changes_popup.newdropdown_id}    ${MEDIUM_WAIT}    ${dropdown_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.content.author.document.review_changes_popup.newdropdown_id}
    ${dropdown.content.author.document.review_changes_popup.dropdown_id.newoption}    Update Dynamic Value    ${dropdown.content.author.document.review_changes_popup.dropdown_id.option}    ${option}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${dropdown.content.author.document.review_changes_popup.dropdown_id.newoption}    ${MEDIUM_WAIT}    ${option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    "${status}" == "False"
        ${dropdown.content.author.document.review_changes_popup.dropdown_id.newoption}    Update Dynamic Value    ${dropdown.content.author.document.review_changes_popup.dropdown_id.option}    Accept all changes
    END
    Click Element In VLMS    ${dropdown.content.author.document.review_changes_popup.dropdown_id.newoption}
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Delete Comments In A Document
    [Documentation]    It used to Delete Comments in a Document
    # robocop: disable=unused-variable
    Navigate To Left Menu In Document    comments
    Wait Until Element Is Visible    ${icon.content.author.document.comments.delete}    ${MEDIUM_WAIT}    Added Comment is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${comments_count}    Get Element Count    ${icon.content.author.document.comments.delete}
    FOR    ${key}    IN RANGE    1    ${comments_count}+1
        Wait Until Element Is Visible    ${icon.content.author.document.comments.delete}    ${MEDIUM_WAIT}    Delete icon is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Keyword Succeeds    6s    2s    Click Element In VLMS    (${icon.content.author.document.comments.delete})[1]
    END

Navigate To Vault Documents Page And Search Document
    [Arguments]    ${author_doc_data}    ${approved_doc_no}
    [Documentation]    It is used to Navigate To Vault Documents Page And Search Document
    Navigate To Module Tab    Vault    View    Document    Vault Documents    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Tab In Vault Documents    Approved
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Tab In Vault Documents    Search
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Parametric Search    ${author_doc_data}    ${approved_doc_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Tab In Vault Documents
    [Arguments]    ${tab}
    [Documentation]    It is used to select tab option in Vault Documents page
    ${label.vault.view.document.newtab}    Update Dynamic Value    ${label.vault.view.document.tab}    ${tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.vault.view.document.newtab}    ${MEDIUM_WAIT}    ${tab} tab is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Clickable And Click    ${label.vault.view.document.newtab}    10

Enter Details In Parametric Search
    [Arguments]    ${approved_doc_data}    ${approved_doc_no}
    [Documentation]    It is used to Enter Details In Parametric Search Section
    Wait Until Element Is Visible     ${iframe.vault.view.document.doc_details}    ${LONG_WAIT}
    Select Frame    ${iframe.vault.view.document.doc_details}
    Wait Until Element Is Visible    ${checkbox.vault.view.document.approved.search.parametric_search.all}    ${MEDIUM_WAIT}    Select All checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    'Expression' in ${approved_doc_data}    Enter Text In Mandatory Fields    pSearch    ${approved_doc_no}
    IF    'Size' in ${approved_doc_data}    Enter Text In Mandatory Fields    limit    ${approved_doc_data}[Size]
    IF    'MetaDataSearch' in ${approved_doc_data}    Select Value For Radio Button    gp    ${approved_doc_data}[MetaDataSearch]
    IF    'IncludeDocument' in ${approved_doc_data}    Select Value For Radio Button    cs    ${approved_doc_data}[IncludeDocument]
    IF    'Parameters' in ${approved_doc_data}
        Scroll Till Element Is Visible    ${checkbox.vault.view.document.approved.search.parametric_search.all}
        wait until time    2
        IF    '${approved_doc_data}[Parameters]'=='SelectAll'
            Wait Until Element Is Visible     ${checkbox.vault.view.document.approved.search.parametric_search.all}    ${LONG_WAIT}
            Select Checkbox    ${checkbox.vault.view.document.approved.search.parametric_search.all}
        ELSE IF    '${approved_doc_data}[Parameters]'!='SelectAll'
            Wait Until Element Is Visible     ${checkbox.vault.view.document.approved.search.parametric_search.all}    ${LONG_WAIT}
            Unselect Checkbox    ${checkbox.vault.view.document.approved.search.parametric_search.all}
            @{select_parameters}    Split String    ${approved_doc_data}[Parameters]    ,
            FOR    ${key}    IN    @{select_parameters}
                ${checkbox.vault.view.document.approved.search.parametric_search.newlabel_checkbox}    Update Dynamic Value    ${checkbox.vault.view.document.approved.search.parametric_search.parameter_checkbox}    ${key}
                Wait Until Element Is Visible    ${checkbox.vault.view.document.approved.search.parametric_search.newlabel_checkbox}    ${LONG_WAIT}    ${key} checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
                Scroll Till Element Is Visible    ${checkbox.vault.view.document.approved.search.parametric_search.newlabel_checkbox}
                Select Checkbox    ${checkbox.vault.view.document.approved.search.parametric_search.newlabel_checkbox}
            END
        END
    END
    IF    'SearchName' in ${approved_doc_data}
        ${uniq_searchName}    Get Unique Test Data    ${approved_doc_data}[SearchName]
        Enter Text In Mandatory Fields    SearchName    ${uniq_searchName}
    END
    IF    'SearchIcon' in ${approved_doc_data}    Click Element In VLMS    ${icon.vault.view.document.approved.search.parametric_section.search}
    Wait Until Element Is Visible    ${button.vault.view.document.approved.search.parametric_section.save_search}    ${LONG_WAIT}
    IF    'SaveSearch' in ${approved_doc_data}    Click Element In VLMS    ${button.vault.view.document.approved.search.parametric_section.save_search}

Select View And Verify Approved Document Details
    [Arguments]    ${approved_doc_data}    ${approved_doc_no}
    [Documentation]    It is used to Select View link And Validate Approved Document Details
    # robocop: disable=too-long-keyword
    Select View In Approved Document Details    ${approved_doc_no}
    @{details}    Split String    ${approved_doc_data}[ApprovedDocDetails]    ,
    ${index}    Set Variable    1
    FOR    ${key}    IN    @{details}
        ${index}    Convert To String    ${index}
        IF    '${key}'=='Authoring Completed On' or '${key}'=='Approved On'
            ${col_value}    Get From Dictionary    ${APPROVED_DOC_DETAILS}    ${key}
            ${label.vault.view.document.approved_doc_details.table.newcolumn_name}    Update Dynamic Values    ${label.vault.view.document.approved_doc_details.table.column_name}    ${index}    ${key}
            Wait Until Element Is Visible    ${label.vault.view.document.approved_doc_details.table.newcolumn_name}    ${SHORT_WAIT}    ${key} is not visible after waiting ${SHORT_WAIT} seconds
            ${label.vault.view.document.approved_doc_details.table.column.newdate}    Update Dynamic Value    ${label.vault.view.document.approved_doc_details.table.column.date}    ${index}
            Wait Until Element Is Visible    ${label.vault.view.document.approved_doc_details.table.column.newdate}    ${SHORT_WAIT}    Date is not visible after waiting ${SHORT_WAIT} seconds
            ${date_timezone_value}    Get Text    ${label.vault.view.document.approved_doc_details.table.column.newdate}
            ${actual_date}    Fetch From Left    ${date_timezone_value}    (
            ${actual_date}    Strip String    ${actual_date}
            ${actual_timezone}    Fetch From Right    ${date_timezone_value}    (
            ${actual_timezone}    Remove String    ${actual_timezone}    )
            ${expected_date}    Fetch From Left    ${col_value}    (
            ${expected_date}    Strip String    ${expected_date}
            ${exp_timezone}    Fetch From Right    ${col_value}    (
            ${exp_timezone}    Remove String    ${exp_timezone}    )
            ${time_differ}    Subtract Date From Date    ${actual_date}    ${expected_date}    number    False    date1_format=%d/%m/%Y %I:%M:%S %p    date2_format=%d/%m/%Y %I:%M:%S %p
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
            Run Keyword And Continue On Failure    Should Be True    ${time_differ}<30
            Run Keyword And Continue On Failure    Should Be Equal    ${exp_timezone}    ${actual_timezone}
            # Log Actual And Expected Results    "${key}" column with "${col_value}" is Displayed    "${key}" column with "${col_value}" should be Displayed
        ELSE
            ${col_value}    Get From Dictionary    ${APPROVED_DOC_DETAILS}    ${key}
            ${label.vault.view.document.approved_doc_details.table.newcolumn_name}    Update Dynamic Values    ${label.vault.view.document.approved_doc_details.table.column_name}    ${index}    ${key}
            Wait Until Element Is Visible    ${label.vault.view.document.approved_doc_details.table.newcolumn_name}    ${SHORT_WAIT}    ${key} is not visible after waiting ${SHORT_WAIT} seconds
            ${label.vault.view.document.approved_doc_details.table.newcolumn.value}    Update Dynamic Values    ${label.vault.view.document.approved_doc_details.table.column.value}    ${index}    ${col_value}
            Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.vault.view.document.approved_doc_details.table.newcolumn.value}    ${SHORT_WAIT}    ${col_value} is not visible after waiting ${SHORT_WAIT} seconds
            # Log Actual And Expected Results    "${key}" column with "${col_value}" is Displayed    "${key}" column with "${col_value}" should be Displayed
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        END
        ${index}    Evaluate    ${index}+1
    END

Select View In Approved Document Details
    [Arguments]    ${approved_doc_no}
    [Documentation]    It is used to select the view link in Approved Document details
    Wait Until Element Is Visible    ${iframe.vault.view.document.approved_doc_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.vault.view.document.approved_doc_details}
    ${link.vault.view.document.approved_doc_details.newview}    Update Dynamic Value    ${link.vault.view.document.approved_doc_details.view}    ${approved_doc_no}
    Wait Until Element Is Visible    ${link.vault.view.document.approved_doc_details.newview}    ${MEDIUM_WAIT}    View link is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${link.vault.view.document.approved_doc_details.newview}
    Switch To Parent Frame
    Wait Until Element Is Visible    ${iframe.vault.view.document.approved_doc_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.vault.view.document.approved_doc_details}
    Wait Until Element Is Visible    ${label.vault.view.document.approved_doc_details.table}    ${MEDIUM_WAIT}    Table is not visible after waiting ${MEDIUM_WAIT} seconds

Enable PDF
    [Arguments]    ${author_doc_data}    ${approved_doc_no}
    [Documentation]    It is used to enable the pdf doc
    Unselect Frame
    Click Top Menu Icons    Refresh
    Select Frame    ${iframe.framecontent}
    Navigate To Tab In Vault Documents    Approved
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Tab In Vault Documents    Search
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details In Parametric Search    ${author_doc_data}    ${approved_doc_no}
    Select View In Approved Document Details    ${approved_doc_no}
    Click Element In VLMS    ${img.vault.view.document.approved_doc_details.table.pdf}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Download And Verify Approved PDF Document
    [Arguments]    ${login_user}    ${login_password}    ${author_doc_data}    ${approved_doc_no}
    [Documentation]    It is used to download and verify the approved pdf document
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${img.vault.view.document.approved_doc_details.table.pdf}
    IF    '${status}'=='False'    Wait Until Keyword Succeeds    ${PDF_LOADING_TIME}    10    Enable PDF    ${author_doc_data}    ${approved_doc_no}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Click Element In VLMS    ${label.vault.view.document.approved_doc_details.table.pdf.download}
    Enter Comments/Description    valtxtReason    ${author_doc_data}[Comments]
    Click Button    ${button.vault.view.document.approved_doc_details.table.pdf.download.comment.submit}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Verify Success Message    Download has been initiated, document will be ready in a while with watermark. We will notify a task in home page to proceed further.    btnMessageOk
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Unselect Frame
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${login_user}    ${login_password}
    Download PDF Report    ${approved_doc_no}
    Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${approved_doc_no}
    ${doc_title}    Get From Dictionary    ${APPROVED_DOC_DETAILS}    Document Title
    Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${doc_title}
    Verify String Should Contain    ${EXPECTED_PDF_DETAILS}    ${EDITED_DOC_DATA}

Create Audit Trail Details
    [Arguments]    ${initiate_data}
    [Documentation]    It is used to Create Audit Trail Details Lists
    ${AUDIT_TRAIL_USERS}    Create Dictionary
    Set Suite Variable    ${AUDIT_TRAIL_USERS}
    @{AUDIT_ACTIVITIES_LIST}    Split String    ${initiate_data}[AuditActivities]    |
    Set Suite Variable    @{AUDIT_ACTIVITIES_LIST}
    log    ${AUDIT_ACTIVITIES_LIST}
    ${AUDIT_TRAIL_DATES}    Create Dictionary
    Set Suite Variable    ${AUDIT_TRAIL_DATES}

Append User Activities For Audit Trail
    [Arguments]    ${index}
    [Documentation]    It is used to Append User Activities For Audit Trail to the list
    ${login_username}    Get Login Username
    Select Frame    ${iframe.framecontent}
    Set To Dictionary    ${AUDIT_TRAIL_USERS}    ${AUDIT_ACTIVITIES_LIST}[${index}]    ${login_username}
    # ${Audit_Users}    Set Variable    ${AUDIT_TRAIL_USERS}
    # Log    ${Audit_Users}
    Set Suite Variable    ${AUDIT_TRAIL_USERS}
    ${date}    Get Current Date
    ${date_time}    Convert Date    ${date}    %d/%m/%Y
    Set To Dictionary    ${AUDIT_TRAIL_DATES}    ${AUDIT_ACTIVITIES_LIST}[${index}]    ${date_time}
    # ${Audit_Dates}    Set Variable    ${AUDIT_TRAIL_DATES}
    # Log    ${Audit_Dates}
    Set Suite Variable    ${AUDIT_TRAIL_DATES}

Navigate To Content Generation And Click Select
    [Documentation]    This keyword will navigate to content generation tab and clicks on select hyperlink
    Navigate To Page Title Tab    Content Generation
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.content_library.select}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.content_library.select}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Accept Review Changes And Delete Comments
    [Arguments]    ${doc_no}
    [Documentation]    This keyword will Accept Review Changes And Delete Comments in the document
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Success Message    Document contains review changes that need to be accepted/rejected    val1_btnAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept/Reject Review Changes    ${doc_no}    accept    Accept All Changes
    Delete Comments In A Document

Add Table In The Embedded Word Doc
    [Arguments]    ${no_of_rows}    ${no_of_columns}    ${content_author_data}
    [Documentation]    It is used to add table in embedded word document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll Down In Document    6
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # \ue007 is for enter key
    Press Keys    None    ENTER
    Click Element In VLMS    ${label.content.author.external_document.word.insert.table}
    Click Element In VLMS    ${img.content.author.external_document.word.insert.table}
    Click Element In VLMS    ${label.content.author.external_document.word.insert_custom_table}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # ${coloumns}    Get Text By Using Javascript    //label[@class="text columns-text"]
    # ${original_text}=    Set Variable    ${coloumns}
    # ${converted_text}=    Replace String Using Regexp    ${original_text}    (\w+)    Converted \1
    # Log    ${converted_text}
    Wait Until Element Is Visible    ${textbox.content.author.external_document.word.table.rows}
    Input Text    ${textbox.content.author.external_document.word.table.rows}    ${no_of_rows}
    Wait Until Element Is Visible    ${textbox.content.author.external_document.word.table.cols}
    Input Text    ${textbox.content.author.external_document.word.table.cols}    ${no_of_columns}
    Click Button    ${button.execution.execute.electronic_execution.textbox_properties.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Add Table Values    ${content_author_data}[TableHeaders]    ${content_author_data}[TableRowValues]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Append Data On Embedded Word Doc
    [Arguments]    ${search_value}    ${replace_value}
    [Documentation]    It is used to append cell data of a table on embedded word document
    Press Keyboard Keypairs    ctrl    f
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.content.author.external_document.word.search}    ${search_value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.content.author.external_document.word.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.content.author.external_document.word.replace}    ${replace_value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Click Element In VLMS    ${button.content.author.external_document.word.search.back}
    Click Element In VLMS    ${button.content.author.external_document.word.search.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.author.external_document.word.search.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.author.external_document.word.search.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.content.author.external_document.word.find_text.close}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Delete Data On Embedded Word Doc
    [Arguments]    ${search_value}
    [Documentation]    It is used to delete cell data from table on embedded word document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Press Keyboard Keypairs    ctrl    f
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.content.author.external_document.word.search}    ${search_value}
    Wait Until Element Is Visible    ${label.content.author.external_document.word.replace}
    Click Element In VLMS    ${label.content.author.external_document.word.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${textbox.content.author.external_document.word.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${textbox.content.author.external_document.word.replace}    ${EMPTY}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Click Element In VLMS    ${button.content.author.external_document.word.search.back}
    Click Element In VLMS    ${button.content.author.external_document.word.search.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.author.external_document.word.search.replace}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.author.external_document.word.search.ok}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.content.author.external_document.word.find_text.close}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Delete Row On Embedded Doc
    [Documentation]    It is used to delete row from the table in embedded word document
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Press Keyboard Key    up
    Select Cells    7    left
    Press Multiple Keyboard Keys    shiftright    shiftleft    delete
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Edit Word Document
    [Arguments]    ${document_no}    ${no_of_rows}    ${no_of_columns}    ${content_author_data}
    [Documentation]    It is used to edit the embedded word document
    Search And Select The Value From The Section    ${document_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Wait Until Element Is Visible    ${iframe.content.document_frame}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.content.document_frame}
    Wait Until Element Is Visible    ${iframe.content.document.frame_editor}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.content.document.frame_editor}
    Click Page Down And Left
    Add New Row Values    ${content_author_data}[Table1NewRowValues]
    Delete Row On Embedded Doc
    IF  '${content_author_data}[Instance]'=='SP2'
    Add Table In The Embedded Word Doc copy    ${no_of_rows}    ${no_of_columns}    ${content_author_data}
    Append Data On Embedded Word Doc sp2    Udhay    ${content_author_data}[AppendedVal]
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Navigate To Page Title Tab    Upload Document Authored Externally
    END
    IF    '${content_author_data}[Instance]' != 'SP2'
    Add Table In The Embedded Word Doc    ${no_of_rows}    ${no_of_columns}    ${content_author_data}
    Append Data On Embedded Word Doc    Udhay    ${content_author_data}[AppendedVal]
    Delete Data On Embedded Word Doc    Uday123
    Unselect Frame
    Select Frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Checkout Document
    [Documentation]    It is used to checkout the document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio    rbtnConfirmYes
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${link.content.author.external_document.check_out}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${link.content.author.external_document.check_out}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains   Do you want to proceed Check Out Process?    ${MEDIUM_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Do you want to proceed Check Out Process?    btnCheckoutOK
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # Wait Until Page Contains    Do you want to proceed Check Out Process?    ${MEDIUM_WAIT}
    #Verify Notification Popup    Do you want to proceed Check Out Process?    btnCheckoutOK
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Unselect Frame
    Get Downloads Folder Path

Checkin Document
    [Arguments]    ${documet_no}    ${file_path}
    [Documentation]    It is used to checkin the document
    Search And Select The Value From The Section    ${documet_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Choose File    ${textbox.checkout.attachments.browse.input}    ${file_path}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${link.content.author.external_document.check_in}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Word Document And Submit
    [Arguments]    ${documet_no}    ${content_author_data}
    [Documentation]    It is used to verify and submit the word document
    Navigate To Page Title Tab    ${documet_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Select Frame    ${iframe.content.document_frame}
    Select Frame    ${iframe.content.document.frame_editor}
    Wait Until Element Is Visible    ${label.content.author.external_document.word}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Remove File    ${DOWNLOADS_FOLDER}\\${WORD_DOCUMENT_NO}.docx
    Select Frame    ${iframe.framecontent}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.content.author.doc.confirm_routing}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Workflow Diagram Is Displayed
    [Arguments]    ${author_data}
    [Documentation]    Verify Workflow Diagram Is Displayed In Additional Information
    Scroll Element Into View    ${img.add_info.workflow.diagram}
    Wait Until Time    2
    Wait Until Element Is Visible    ${img.add_info.workflow.diagram}    ${MEDIUM_WAIT}    Workflow Diagram is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${img.add_info.workflow.diagram}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.document.workflow_diagram.initiated}    ${MEDIUM_WAIT}    Initiated activity is not visible after waiting for ${MEDIUM_WAIT} seconds
    @{activities}    Split String    ${author_data}[AuditActivities]    |
    @{wf_list}    Split String    ${author_data}[WorkFlowDetails]    |
    FOR    ${key}    IN    @{wf_list}
        @{index_list}    Split String    ${key}    -
        ${audit_index}    Set Variable    ${index_list}[0]
        ${svg_indexes}    Set Variable    ${index_list}[1]
        Get And Verify Activities In WorkFlow Diagram    ${svg_indexes}    ${activities}[${audit_index}]
    END
    Scroll Element Into View    ${label.content.author.document.workflow_diagram.approver}
    Wait Until Time    2
    ${approver}    Get Text    ${label.content.author.document.workflow_diagram.approver}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${approver}    ${AUTHOR_DOC_APPROVER}

Get Activity Details From WorkFlow Diagram
    [Arguments]    ${svg_indexes}
    [Documentation]    This keyword will Get Activity Details From WorkFlow Diagram
    @{svg_index_list}    Split String    ${svg_indexes}    ,
    ${user}    Get Text    (${label.content.author.document.workflow_diagram.activity_details})[${svg_index_list}[0]]
    ${activity}    Get Text    (${label.content.author.document.workflow_diagram.activity_details})[${svg_index_list}[1]]
    Scroll Element Into View    (${label.content.author.document.workflow_diagram.activity_details})[${svg_index_list}[2]]
    ${date}    Get Text    (${label.content.author.document.workflow_diagram.activity_details})[${svg_index_list}[2]]
    RETURN    ${activity}    ${user}    ${date}

Get And Verify Activities In WorkFlow Diagram
    [Arguments]    ${svg_indexes}    ${audit_activity}
    [Documentation]    This keyword will Get and Verify Activities In WorkFlow Diagram
    ${wf_activity}    ${wf_user}    ${wf_date}    Get Activity Details From WorkFlow Diagram    ${svg_indexes}
    ${activity_user}    Get From Dictionary    ${AUDIT_TRAIL_USERS}    ${audit_activity}
    ${activity_date}    Get From Dictionary    ${AUDIT_TRAIL_DATES}    ${audit_activity}
    Run Keyword And Continue On Failure    Should Contain    ${activity_date}    ${wf_date}
    #Run Keyword And Continue On Failure    Should Contain    ${activity_user}    ${wf_user}
    # Log Actual And Expected Results    ${wf_activity} by ${wf_user} on ${wf_date}    ${wf_activity} by ${activity_user} on ${activity_date}

Navigate To Author External Document
    [Documentation]    This keyword is used to navigate to the Author External Document page
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Add Table In The Embedded Word Doc copy
    [Arguments]    ${no_of_rows}    ${no_of_columns}    ${content_author_data}
    [Documentation]    It is used to add table in embedded word document
    Scroll Down In Document    6
    Press Keys    None    ENTER
    Click Element In VLMS    ${label.content.author.external_document.word.insert.table}
    Click Element In VLMS    ${img.content.author.external_document.word.insert.table}
    Click Element In VLMS    ${label.content.author.external_document.word.insert_custom_table}
    ${coloumns}    Get Text By Using Javascript    //label[@class="text columns-text"]
    ${original_text col}=    Set Variable    ${coloumns}
    ${textbox.content.author.external_document.word.table.column2}    Update Dynamic Value   ${textbox.content.author.external_document.word.table.column1}    ${original_text col}
    Wait Until Element Is Visible    ${textbox.content.author.external_document.word.table.column2}   
    Input Text    ${textbox.content.author.external_document.word.table.column2}    ${no_of_columns}
    ${coloumns}    Get Text By Using Javascript    //label[@class="text rows-text"]
    ${original_text row}=    Set Variable    ${coloumns}
    ${textbox.content.author.external_document.word.table.rows2}    Update Dynamic Value   ${textbox.content.author.external_document.word.table.rows1}    ${original_text row}
    Wait Until Element Is Visible    ${textbox.content.author.external_document.word.table.rows2}
    Input Text    ${textbox.content.author.external_document.word.table.rows2}    ${no_of_rows}
    Click Button    ${button.execution.execute.electronic_execution.textbox_properties.ok}
    Add Table Values    ${content_author_data}[TableHeaders]    ${content_author_data}[TableRowValues]
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Append Data On Embedded Word Doc sp2
    [Arguments]    ${search_value}    ${replace_value}
    [Documentation]    It is used to append cell data of a table on embedded word document
    Press Keyboard Keypairs    ctrl    f
    Wait Until Element Is Visible    ${Edit.word.document.serach.field}    ${LONG_WAIT}
    Input Text   ${Edit.word.document.serach.field}    ${search_value}
    Wait Until Element Is Visible    ${Edit.word.document.edit.button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Edit.word.document.edit.button}
    Wait Until Element Is Visible    ${Edit.word.document.serach.input.text}    ${MEDIUM_WAIT}
    Input Text    ${Edit.word.document.serach.input.text}     Replaced value
    Wait Until Element Is Visible    ${Edit.word.document.Replace.button}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Edit.word.document.Replace.button}
    Wait Until Element Is Visible    ${Edit.word.document.close.icon}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${Edit.word.document.close.icon}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Create Template Group
    [Documentation]    Fill the template group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    ${count}    Get Length    ${tg_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${dict_data}    Set Variable    ${tg_data}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'GroupName' in ${dict_data}    Enter Text In Mandatory Fields    boxTitle    ${dict_data}[GroupName]
        IF    'Description' in ${dict_data}    Enter Text In Mandatory Fields    boxDescription    ${dict_data}[Description]
        IF    'Button' in ${dict_data}    Select Submit/Reset Button    ${dict_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${dict_data}[GroupName] Template Group has been created.    ${dict_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Template Group Creation
    [Documentation]    this keyword used to create template group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    IF    'GroupName' in ${tg_data}    Enter Text In Mandatory Fields    boxTitle    ${tg_data}[GroupName]
    IF    'Description' in ${tg_data}    Enter Text In Mandatory Fields    boxDescription    ${tg_data}[Description]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[GroupName] Template Group has been created.    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Template Group Page
    [Arguments]    ${tg_name}
    [Documentation]    This keyword is used to navigate to the Edit Template Group page
    Navigate To Module Tab     Content    Edit    Template Group    Select Template Group to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${tg_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Template Page
    [Arguments]    ${tg_name}
    [Documentation]    This keyword is used to navigate to the Edit Template page
    Navigate To Module Tab     Content    Edit    Template    Select Template to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${tg_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Template Group
    [Documentation]    this keyword used to Edit Template Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Template Group Page    ${tg_data}[GroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditGroupName' in ${tg_data}    Enter Text In Mandatory Fields    boxTitle    ${tg_data}[EditGroupName]
    IF    'EditDescription' in ${tg_data}    Enter Text In Mandatory Fields    boxDescription    ${tg_data}[EditDescription]
    IF    'EditComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[EditComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditGroupName] Template Group has been edited    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivate Template Group
    [Documentation]    this keyword used to Deactivate Template Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Template Group Page    ${tg_data}[EditGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeactivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[DeactivateComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditGroupName] Template Group has been deactivated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate Template Group
    [Documentation]    this keyword used to Activate Template Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Template Group Page    ${tg_data}[EditGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[ActivateComments]
    IF    'ActivateButton' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[ActivateButton]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditGroupName] Template Group has been activated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate Template Group
    [Documentation]    this keyword used to Terminate Template Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Template Group Page    ${tg_data}[EditGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[TerminateComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditGroupName] Template Group has been terminated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create Template
    [Documentation]    This keyword will navigate to create template page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Create    Template    Select Templates to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${tab.template.create}    ${MEDIUM_WAIT}

Template Creation and Route For Review/Approval
    [Arguments]    ${template_data}    ${user_name}    ${password}    ${PR_user_name}    ${PR_password}    ${AP_user_name}    ${AP_password}
    [Documentation]    This keyword is to for entering required details in create template screen
    ${count}    Get Length    ${template_data}
    FOR    ${key}    IN RANGE    0    ${count}
        ${create_data}    Set Variable    ${template_data}[${key}]
        Navigate To Create Template
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        #IF    'TaskType' in ${create_data}    Select Value For Radio Button    rbtNew    ${create_data}[TaskType]
        IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${tempfor}    Set Variable    ${create_data}[Template For]
        IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateName' in ${create_data}
            ${TemplateName}    Get Unique Test Data    ${create_data}[TemplateName]
            Enter Text In Mandatory Fields    BoxName    ${TemplateName}
        END
        ${TEMPLATE_NAME}    Set Variable    ${TemplateName}
        Set Suite Variable    ${TEMPLATE_NAME}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplatePrefix' in ${create_data}    Enter Text In Mandatory Fields    Prefix    ${create_data}[TemplatePrefix]
        ${TEMPLATE_PREFIX}    Set Variable    ${create_data}[TemplatePrefix]
        Set Suite Variable    ${TEMPLATE_PREFIX}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TemplateDescription' in ${create_data}
            Wait Until Element Is Visible    ${iframe.content.template.description}    ${LONG_WAIT}
            Select Frame    ${iframe.content.template.description}
            Javascript Click    ${body.template.description}
            Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
            Switch To Parent Frame
        END
        IF    '${create_data}[Template For]'=='Validation Plan' or '${create_data}[Template For]'=='Validation Summary'
            ${split_Section}    Split String    ${create_data}[Section]    |
            ${count}    Get Length    ${split_Section}
            FOR    ${key}    IN RANGE    0    ${count}
                ${checkbox.create.tempate.section.validtion.updated}    Update Dynamic Value    ${checkbox.create.tempate.section.validtion}    ${split_Section}[${key}]
                Javascript Click    ${checkbox.create.tempate.section.validtion.updated}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
        END
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Upload External Document And Verify Success Message    ${create_data}[FileName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${create_data}[ApprovalRequired]' == 'rdoYes'
            IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
            IF    'TargetDateType' in ${create_data}
                Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
                Select Target Date    ${create_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${create_data}[Year]    ${create_data}[Month]    ${create_data}[Date]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            IF    'WorkFlow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[WorkFlow]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    '${create_data}[PeerReview]' == 'Yes'
                IF    'PeerReview' in ${create_data}    Select Value From Dropdown    ddlUserType    Peer Review
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Users For Peer Review    ${REVIEWER}   ${create_data}[Tenure]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
                ${template_id}    Get Text    ${tab.template.id}
                Set Suite Variable    ${template_id}
                IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                ${logged_user}    ${date_time}    Handle Electronic Sign    ${user_name}    ${password}     Submit
                ${time_zone}    Get Timezone
                Select Frame    ${iframe.framecontent}
                ${APPROVED_DOC_DETAILS}    Create Dictionary
                Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed By    ${logged_user}
                ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
                Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed On    ${date_time_zone}
                Set Suite Variable    ${APPROVED_DOC_DETAILS}
                Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for PeerReview    ${create_data}[ButtonOption]
                Peer Review Template    ${template_id}    ${create_data}    ${PR_user_name}    ${PR_password}    ${user_name}    ${password}
                Logout From VLMS Application
                Login To VLMS    ${user_name}    ${password}
                Navigate To Reviewed Template    ${template_id}
                Navigate To Page Title Tab    Peer Reviewed Template Task
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'RouteFor' in ${create_data}    Select Value From Dropdown with Text    ddlUserType    ${create_data}[RouteFor]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
                ${TEMPLATE_ID}    Get Text    ${tab.template.id}
                Set Suite Variable    ${TEMPLATE_ID}
                IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Handle Electronic Sign    ${user_name}    ${password}     Submit
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for ${create_data}[RouteFor]    ${create_data}[ButtonOption]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ELSE
                IF    'RouteFor' in ${create_data}    Select Value From Dropdown with Text    ddlUserType    ${create_data}[RouteFor]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
                ${TEMPLATE_ID}    Get Text    ${tab.template.id}
                Set Suite Variable    ${TEMPLATE_ID}
                IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Handle Electronic Sign    ${user_name}    ${password}     Submit
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for ${create_data}[RouteFor]    ${create_data}[ButtonOption]
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
            END
            Review Template    ${template_id}    ${create_data}    ${PR_user_name}    ${PR_password}    ${user_name}    ${password}
            Route The Template For Approval    ${template_id}    ${create_data}    ${user_name}    ${password}
            Approve Template    ${template_id}    ${create_data}    ${AP_user_name}    ${AP_password}
            IF    '${create_data}[Template For]'=='Document'
                Bind The Created Template    ${create_data}    ${template_id}    ${AP_user_name}    ${AP_password}
            END
            Logout From VLMS Application
            Login To VLMS    ${user_name}    ${password}
        ELSE
            IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
            IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
            ${template_id}    Get Text    ${tab.template.id}
            Set Suite Variable    ${template_id}
            IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
            Handle Electronic Sign    ${user_name}    ${password}     Submit
            Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been created    ${create_data}[ButtonOption]
            IF    '${create_data}[Template For]'=='Document'
                Bind The Created Template    ${create_data}    ${TemplateName}    ${user_name}    ${password}
            END
        END
    END

Navigate To Review Template
    [Arguments]    ${TemplateName}
    [Documentation]    It is used to Navigate To Review Template
    Navigate To Module Tab    Content    Review    Template    Review Template
    Search And Select The Value From The Section    ${TemplateName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}

Peer Review Template
    [Arguments]    ${TemplateName}    ${review_data}    ${PR_user_name}    ${PR_password}    ${user_name}    ${password}
    [Documentation]    It is used to complete the peer review of Template
    Logout From VLMS Application
    Login To VLMS    ${PR_user_name}    ${PR_password}
    Navigate To Review Template    ${TemplateName}
    Navigate To Page Title Tab    ${review_data}[PeerReviewPageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${review_data}    Select Value For Radio Button    ConfirmReview    ${review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${review_data}    Select Value For Radio Button    rbtntransfer    ${review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${review_data}    Select Value From Dropdown    Transferto    ${review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'PeerReviewed' in ${review_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${review_data}    Enter Text In Mandatory Fields    Comments    ${review_data}[Comments]
    IF    'Button' in ${review_data}    Select Submit/Reset Button    ${review_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${PR_user_name}    ${PR_password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${review_data}[TemplateName]-${template_id} Template has been Reviewed    ${review_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Login To VLMS    ${user_name}    ${password}

Review Template
    [Arguments]    ${template_id}    ${review_data}    ${Rev_user_name}    ${Rev_password}    ${user_name}    ${password}
    [Documentation]    It is used to complete the review of Template
    Logout From VLMS Application
    Login To VLMS    ${Rev_user_name}    ${Rev_password}
    Navigate To Review Template    ${TemplateName}
    Accept Document And Accept The Popup    Review Template has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${review_data}[ReviewPageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${review_data}    Select Value For Radio Button    ConfirmReview    ${review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${review_data}    Select Value For Radio Button    rbtntransfer    ${review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${review_data}    Select Value From Dropdown    Transferto    ${review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${review_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${review_data}    Enter Text In Mandatory Fields    Comments    ${review_data}[Comments]
    IF    'Button' in ${review_data}    Select Submit/Reset Button    ${review_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${Rev_user_name}    ${Rev_password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${review_data}[TemplateName]-${template_id} Template has been Reviewed    ${review_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Navigate To Reviewed Template
    [Arguments]    ${TemplateName}
    [Documentation]    It is used to Navigate To Reviewed Template
    Navigate To Module Tab    Content    Create    Template    Select Templates to Author    True
    Search And Select The Value From The Section    ${TemplateName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}

Route The Template For Approval
    [Arguments]    ${template_id}    ${reviewed_data}    ${user_name}    ${password}
    [Documentation]    It is used for routing the Reviewed Template for approval
    Login To VLMS    ${user_name}    ${password}
    Navigate To Reviewed Template    ${TemplateName}
    Navigate To Page Title Tab    ${reviewed_data}[ReviewedPageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${reviewed_data}    Select Value For Radio Button    ConfirmYes    ${reviewed_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewedRouteFor' in ${reviewed_data}    Select Value From Dropdown    ddlUserType    ${reviewed_data}[ReviewedRouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${reviewed_data}    Enter Comments/Description    txtComments    ${reviewed_data}[Comments]
    IF    'Button' in ${reviewed_data}    Select Submit/Reset Button    ${reviewed_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Document Template ${reviewed_data}[TemplateName]-${template_id} has been routed for ${reviewed_data}[ReviewedRouteFor]    ${reviewed_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Navigate To Approve Template
    [Arguments]    ${template_id}
    [Documentation]    It is used to Navigate To Approve Template
    Navigate To Module Tab    Content    Approve    Template    Approve Template
    Search And Select The Value From The Section    ${TemplateName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}

Approve Template
    [Arguments]    ${template_id}    ${approve_data}    ${App_user_name}    ${App_password}
    [Documentation]    It is used to complete the approve of Template
    Login To VLMS    ${App_user_name}    ${App_password}
    Navigate To Approve Template    ${TemplateName}
    Accept Document And Accept The Popup    Approve Template has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${approve_data}[ApprovePageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${approve_data}    Select Value For Radio Button    rbtntransfer    ${approve_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${approve_data}    Select Value From Dropdown    Transferto    ${approve_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Approved' in ${approve_data}
        IF    '${approve_data}[Approved]' == 'Yes'
            Click Button In VLMS    rdoApprovalYes
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'ApprovedData' in ${approve_data}
                IF    '${approve_data}[ApprovedData]'=='GetDetails'
                    Set To Dictionary    ${APPROVED_DOC_DETAILS}    Template ID    ${template_id}
                    ${doc_title}    Set Variable    ${TEMPLATE_NAME}
                    Set To Dictionary    ${APPROVED_DOC_DETAILS}    Document Title    ${doc_title}
                    ${description}    Set Variable    ${approve_data}[TemplateDescription]
                    Set To Dictionary    ${APPROVED_DOC_DETAILS}    Description    ${description}
                END
            END
        ELSE
            Click Button In VLMS    rdoApprovalNo
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    IF    'Comments' in ${approve_data}    Enter Text In Mandatory Fields    Comments    ${approve_data}[Comments]
    IF    'Button' in ${approve_data}    Select Submit/Reset Button    ${approve_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${logged_user}    ${date_time}    Handle Electronic Sign    ${App_user_name}    ${App_password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovedData' in ${approve_data}
        IF    '${approve_data}[ApprovedData]'=='GetDetails'
            ${time_zone}    Get Timezone
            Select Frame    ${iframe.framecontent}
            ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
            Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved By    ${logged_user}
            Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved On    ${date_time_zone}
        END
    END
    Verify Confirmation Popup    ${approve_data}[TemplateName]-${template_id} Template has been Approved    ${approve_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Bind The Created Template
    [Documentation]    Bind The Created Template
    [Arguments]    ${bind_data}    ${TemplateName}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Bind    Template    Bind Template
    Enter Details In Bind Template Page    ${bind_data}    ${TemplateName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Template has been Bound     ${bind_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Content To Bind Template
    [Arguments]    ${bind_data}
    [Documentation]    This will select Caterory or SubCategory or Entity as mentioned in user input
    Click Element In VLMS    ${dropdown.content.bind.template}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{list}    Split String    ${bind_data}[BindTemplateWith]    ,
    FOR    ${key}    IN    @{list}
        IF    '${bind_data}[BoundTo]' == 'Category'
            Wait Until Element Is Visible    (${textbox.bindto.search})[1]    ${MEDIUM_WAIT}    Search box is not visible after waiting ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Input Text    (${textbox.bindto.search})[1]    ${key}
            ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}   ${key}
            Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
            Clear Element Text    (${textbox.bindto.search})[1]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${button.boundTo.new}    Update Dynamic Value    ${button.boundTo}    ${bind_data}[BoundTo]
            Wait Until Element Is Visible    ${button.boundTo.new}    ${MEDIUM_WAIT}    ${bind_data}[BoundTo] button is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${button.boundTo.new}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE IF    '${bind_data}[BoundTo]' == 'Entity'
            Wait Until Element Is Visible    (${textbox.bindto.search})[3]    ${MEDIUM_WAIT}    Search box is not visible after waiting ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Input Text    (${textbox.bindto.search})[3]    ${key}
            ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}   ${key}
            Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
            Clear Element Text    (${textbox.bindto.search})[3]
        ELSE
            Wait Until Element Is Visible    (${textbox.bindto.search})[2]    ${MEDIUM_WAIT}    Search box is not visible after waiting ${MEDIUM_WAIT} seconds
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Input Text    (${textbox.bindto.search})[2]    ${key}
            ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}   ${key}
            Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
            Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
            Clear Element Text    (${textbox.bindto.search})[2]    
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Bind Template Page
    [Arguments]    ${bind_data}    ${templateid}
    [Documentation]    This will bind the created template as specified by user
    ${button.boundTo.new}    Update Dynamic Value    ${button.boundTo}    ${bind_data}[BoundTo]
    Wait Until Element Is Visible    ${button.boundTo.new}    ${MEDIUM_WAIT}    ${bind_data}[BoundTo] button is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.boundTo.new}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Content To Bind Template    ${bind_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTemplateType    ${bind_data}[Template Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    3
    Click Element In VLMS    ${dropdown.template.tobind}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.template.tobind.search}    ${MEDIUM_WAIT}    Search box is not visible after waiting ${MEDIUM_WAIT} seconds
    Input Text    ${textbox.template.tobind.search}    ${templateid}
    ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}   ${templateid}
    # Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
    # Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
    IF    '${status}'=='pass'
        Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE    
        Wait Until Keyword Succeeds    4 Min    ${SHORT_WAIT}   Select QSR Template ID In Bind Template    ${bind_data}    ${templateid}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${dropdown.template.tobind}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Save
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${checkbox.bind.template.contenttype}    ${MEDIUM_WAIT}    All checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.bind.template.contenttype}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${checkbox.bind.template.workflow.applicableto}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${bind_data}    Enter Comments/Description    txtComments    ${bind_data}[Comments]
    IF    'Button' in ${bind_data}    Select Submit/Reset Button    ${bind_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select QSR Template ID In Bind Template
    [Arguments]    ${bind_data}    ${templateid}
    [Documentation]    This will bind the created template as specified by user
    Unselect Frame
    Click Top Menu Icons    Refresh
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    select frame    ${iframe.framecontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Content To Bind Template    ${bind_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTemplateType    ${bind_data}[Template Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${dropdown.template.tobind}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.template.tobind.search}    ${MEDIUM_WAIT}    Search box is not visible after waiting ${MEDIUM_WAIT} seconds
    Input Text    ${textbox.template.tobind.search}    ${templateid}
    ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}   ${templateid}
    Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Checkbox is not visible after waiting ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Bind Template Pop Up Message
    [Arguments]    ${option}
    [Documentation]    This will Verify template name, template id & Handle Notification pop-up by clicking with Ok or Home button
    Wait Until Element Is Visible    ${label.notification_popup}
    ${template_expected_msg}    Set Variable    Template has been Bound
    Verify Confirmation Popup    ${template_expected_msg}    ${option}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivate Template
    [Documentation]    this keyword used to Deactivate Template
    [arguments]    ${tg_data}    ${template_id}    ${user_name}    ${password}
    Navigate To Edit Template Page    ${TemplateName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeactivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[DeactivateComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${TEMPLATE_NAME}-${template_id} Template has been deactivated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate Template
    [Documentation]    this keyword used to Activate Template
    [arguments]    ${tg_data}    ${template_id}    ${user_name}    ${password}
    Navigate To Edit Template Page    ${TemplateName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Inactive Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[ActivateComments]
    IF    'ActivateButton' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[ActivateButton]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${TEMPLATE_NAME}-${template_id} Template has been activated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

View Template details in Vault Manager
    [Documentation]    this keyword used to View Template details in Vault Manager
    [arguments]    ${tg_data}    ${TemplateName}
    Navigate To Vault Documents Page And Search Document    ${tg_data}    ${template_id}
    Select View And Verify Approved Document Details    ${tg_data}    ${template_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Revise Template
    [Documentation]    this keyword used to View Template details in Vault Manager
    [arguments]    ${create_data}    ${template_id}    ${user_name}    ${password}
    Navigate To Create Template
    Select Value For Radio Button    DocType    rbtRevision
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${tempfor}    Set Variable    ${create_data}[Template For]
    IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlAppTemplate    ${template_id}-[${TEMPLATE_NAME}]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviseTemplateName' in ${create_data}
        ${ReviseTemplateName}    Get Unique Test Data    ${create_data}[ReviseTemplateName]
        Enter Text In Mandatory Fields    BoxName    ${ReviseTemplateName}
    END
    ${REVISED_TEMPLATE_NAME}    Set Variable    ${ReviseTemplateName}
    Set Suite Variable    ${REVISED_TEMPLATE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplateDescription' in ${create_data}
        Wait Until Element Is Visible    ${iframe.content.template.description}    ${LONG_WAIT}
        Select Frame    ${iframe.content.template.description}
        Javascript Click    ${body.template.description}
        Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
        Switch To Parent Frame
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RevisedApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[RevisedApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
    ${REVISEDTEMPLATE_ID}    Get Text    ${tab.template.id}
    Set Suite Variable    ${REVISEDTEMPLATE_ID}
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${logged_user}    ${date_time}    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${create_data}[ApprovedData]'=='GetDetails'
        ${time_zone}    Get Timezone
        Select Frame    ${iframe.framecontent}
        ${APPROVED_DOC_DETAILS}    Create Dictionary
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed By    ${logged_user}
        ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed On    ${date_time_zone}
        Set Suite Variable    ${APPROVED_DOC_DETAILS}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Template ID    ${REVISEDTEMPLATE_ID}
        ${doc_title}    Set Variable    ${create_data}[ReviseTemplateName]
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Document Title    ${doc_title}
        ${description}    Set Variable    ${create_data}[TemplateDescription]
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Description    ${description}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved By    ${logged_user}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved On    ${date_time_zone}
    END
    Verify Confirmation Popup    ${REVISED_TEMPLATE_NAME}-${REVISEDTEMPLATE_ID} Template has been created    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Template Edit and Terminate
    [Arguments]    ${create_data}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in create template screen
    Navigate To Create Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${create_data}    Select Value For Radio Button    rbtNew    ${create_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${tempfor}    Set Variable    ${create_data}[Template For]
    IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplateName' in ${create_data}
        ${TemplateName}    Get Unique Test Data    ${create_data}[TemplateName]
        Enter Text In Mandatory Fields    BoxName    ${TemplateName}
    END
    ${TEMPLATE_NAME}    Set Variable    ${TemplateName}
    Set Suite Variable    ${TEMPLATE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplatePrefix' in ${create_data}    Enter Text In Mandatory Fields    Prefix    ${create_data}[TemplatePrefix]
    ${TEMPLATE_PREFIX}    Set Variable    ${create_data}[TemplatePrefix]
    Set Suite Variable    ${TEMPLATE_PREFIX}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplateDescription' in ${create_data}
        Wait Until Element Is Visible    ${iframe.content.template.description}    ${LONG_WAIT}
        Select Frame    ${iframe.content.template.description}
        Javascript Click    ${body.template.description}
        Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
        Switch To Parent Frame
    END
    IF    '${create_data}[Template For]'=='Validation Plan' or '${create_data}[Template For]'=='Validation Summary'
        ${split_Section}    Split String    ${create_data}[Section]    |
        ${count}    Get Length    ${split_Section}
        FOR    ${key}    IN RANGE    0    ${count}
            ${checkbox.create.tempate.section.validtion.updated}    Update Dynamic Value    ${checkbox.create.tempate.section.validtion}    ${split_Section}[${key}]
            Javascript Click    ${checkbox.create.tempate.section.validtion.updated}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Upload External Document And Verify Success Message    ${create_data}[FileName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${create_data}[ApprovalRequired]' == 'rdoYes'
        IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TargetDateType' in ${create_data}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Select Target Date    ${create_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${create_data}[Year]    ${create_data}[Month]    ${create_data}[Date]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        IF    'WorkFlow' in ${create_data}    Select Value From Dropdown with Text    select2-ddWorkFlow-container    ${create_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${create_data}    Select Value From Dropdown with Text    ddlUserType    ${create_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
        ${TEMPLATE_ID}    Get Text    ${tab.template.id}
        Set Suite Variable    ${TEMPLATE_ID}
        IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign    ${user_name}    ${password}     Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for ${create_data}[RouteFor]    ${create_data}[ButtonOption]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Edit Template    ${create_data}    ${template_id}    ${user_name}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Terminate Template    ${create_data}    ${template_id}    ${user_name}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Template
    [Arguments]    ${create_data}    ${template_id}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in create template screen
    Navigate To Edit Template Page    ${template_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditedTemplateName' in ${create_data}
        Enter Text In Mandatory Fields    BoxName    ${create_data}[EditedTemplateName]
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[EditComments]
    ${EDITED_TEMPLATE_ID}    Get Text    ${tab.template.id}
    Set Suite Variable    ${EDITED_TEMPLATE_ID}
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditedTemplateName]-${EDITED_TEMPLATE_ID} Template has been edited    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate Template
    [Arguments]    ${create_data}    ${template_id}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in create template screen
    Navigate To Edit Template Page    ${template_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminateComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[TerminateComments]
    ${EDITED_TEMPLATE_ID}    Get Text    ${tab.template.id}
    Set Suite Variable    ${EDITED_TEMPLATE_ID}
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditedTemplateName]-${EDITED_TEMPLATE_ID} Template has been terminated    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Craete Content Libraray Group
    [Arguments]    ${table_name_list}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Initiate Content Library
    ${count}    Get Length    ${table_name_list}
    FOR    ${key}    IN RANGE    0    ${count}
        ${content_data}    Set Variable     ${table_name_list}[${key}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Text In Mandatory Fields    boxTitle    ${content_data}[ContentLibraryGroupName]
        Enter Text In Mandatory Fields    boxDescription    ${content_data}[Description]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${content_data}[ContentLibraryGroupName] Content Library Group has been created    btnMessageOk
        ${ContentLibraryGroupName}    Set Variable    ${content_data}[ContentLibraryGroupName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Create Content Libraray Group
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This Keyword is used to Initiate Content Library
        Enter Text In Mandatory Fields    boxTitle    ${content_data}[ContentLibraryGroupName]
        Enter Text In Mandatory Fields    boxDescription    ${content_data}[Description]
        Select Submit/Reset Button    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Confirmation Popup    ${content_data}[ContentLibraryGroupName] Content Library Group has been created    btnMessageOk
        ${ContentLibraryGroupName}    Set Variable    ${content_data}[ContentLibraryGroupName]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Edit Content Library Group
    [Arguments]    ${template_group}
    [Documentation]    It is used to Navigate To Approve Template
    Navigate To Module Tab    Content    Edit    Content Library Group    Select Content Library Group to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${template_group}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Content Library Group
    [Arguments]    ${create_data}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in Edit Content Library Group
    Navigate To Edit Content Library Group    ${create_data}[ContentLibraryGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditContentLibraryGroupName' in ${create_data}    Enter Text In Mandatory Fields    boxTitle    ${create_data}[EditContentLibraryGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditDescription' in ${create_data}    Enter Text In Mandatory Fields    boxDescription    ${create_data}[EditDescription]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[EditComments]
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditContentLibraryGroupName] Content Library Group has been edited    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate Content Library Group
    [Arguments]    ${create_data}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in Terminate Content Library Group
    Navigate To Edit Content Library Group    ${create_data}[EditContentLibraryGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminateComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[TerminateComments]
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditContentLibraryGroupName] Content Library Group has been terminated    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivate Content Library Group
    [Documentation]    this keyword used to Deactivate Content Library Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Content Library Group    ${tg_data}[EditContentLibraryGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeactivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[DeactivateComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditContentLibraryGroupName] Content Library Group has been deactivated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate Content Library Group
    [Documentation]    this keyword used to Activate Content Library Group
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Content Library Group    ${tg_data}[EditContentLibraryGroupName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[ActivateComments]
    IF    'ActivateButton' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[ActivateButton]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${tg_data}[EditContentLibraryGroupName] Content Library Group has been activated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Author Content Library with Workflow
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Content Library
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting ${LONG_WAIT} seconds
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create}    ${MEDIUM_WAIT}    Create Link is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${link.content.author.content_library.select_task.create}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.select_req}    ${MEDIUM_WAIT}    Select Link is not visible after waiting ${MEDIUM_WAIT} seconds
    END
    IF    'SelectRequirements' in ${content_data}
        Click Element In VLMS    ${link.content.author.content_library.select_task.create.select_req}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Requirements    ${content_data}[SelectRequirements]
    END
    Wait Until Element Is Visible    ${label.contentlibraryNo.content.author.contentlibrary}    ${MEDIUM_WAIT}
    ${CONTENT_LIBRARY_NO}    Get Text    ${label.contentlibraryNo.content.author.contentlibrary}
    Set Test Variable    ${CONTENT_LIBRARY_NO}
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    TestFnTitle    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Prefix' in ${content_data}    Enter Text In Mandatory Fields    TestFnPrefix    ${content_data}[Prefix]
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    BoxName    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        Upload External Document And Verify Success Message    ${content_data}[FileName]
    END
    IF    'ContentLibraryStructure' in ${content_data}    Select Value From Dropdown    ddlTable    ${content_data}[ContentLibraryStructure]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RowDetails1' in ${content_data}
        Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add a row icon is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
        Select Requirements From Content Table And Verify Displayed Details    ${content_data}[RowNo1]    ${content_data}[ContentTableRequirements]
        Enter Details In Content Library Table    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
        Verify Entered Details In The Content Library Grid    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[ApprovalRequired]'=='rdoYes'
        IF    'ApprovalRequired' in ${content_data}    Select Value For Radio Button    check    ${content_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${content_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${content_data}    Select Value From Dropdown with Text    ddlUserType    ${content_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${content_data}[RouteFor]' == 'Peer Review'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${content_data}[Tenure]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Comments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[Comments]
            IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
            ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} has been routed for review
            Set Test Variable    ${EXPECTED_SUCCESS_MSG}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Logout From VLMS Application
            Content library Peer Review process    ${content_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
            Content library route to review    ${content_data}    ${user_name}    ${password}
            Content library Review process    ${content_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
            Content library route to approval    ${content_data}    ${user_name}    ${password}
            Content Library Approval Process    ${content_data}    ${APPROVER}    ${APPROVER_PASSWORD}
        ELSE
            IF    'Comments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[Comments]
            IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} has been routed for Peer Review
            Set Test Variable    ${EXPECTED_SUCCESS_MSG}
            Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
            Logout From VLMS Application
            Content library Review process    ${content_data}    ${REVIEWER}    ${REVIEWER_PASSWORD}
            Content library route to approval    ${content_data}    ${user_name}    ${password}
            Content Library Approval Process    ${content_data}    ${APPROVER}    ${APPROVER_PASSWORD}
        END
    ELSE
        IF    'ApprovalRequired' in ${content_data}    Select Value For Radio Button    check    ${content_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} Content Library has been created
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
        Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
    END

Content library Peer Review process
    [Arguments]    ${content_data}    ${user_name}    ${password}
    Login To VLMS Application    ${BASE_URL}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Review    Content Library    Review Content library
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    # Click Accept Button And Accept The Popup    Review Content Library has been accepted
    Navigate To Page Title Tab    Peer Review Content library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ContentLibraryName}-${CONTENT_LIBRARY_NO} Content Library has been Reviewed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Content library Review process
    [Arguments]    ${content_data}    ${user_name}    ${password}
    Login To VLMS Application    ${BASE_URL}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Review    Content Library    Review Content library
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Click Accept Button And Accept The Popup    Review Content Library has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Review Content library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ContentLibraryName}-${CONTENT_LIBRARY_NO} Content Library has been Reviewed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Content library route to review
    [Arguments]    ${content_data}    ${user_name}    ${password}
    Login To VLMS Application    ${BASE_URL}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Author    Content Library    Select Content Library
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Navigate To Page Title Tab    Peer Reviewed Content Library Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text    ddlUserType    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${ContentLibraryName}--${CONTENT_LIBRARY_NO} has been routed for Review
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Content library route to approval
    [Arguments]    ${content_data}    ${user_name}    ${password}
    Login To VLMS Application    ${BASE_URL}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Author    Content Library    Select Content Library
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Navigate To Page Title Tab    Reviewed Content Library Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlUserType    Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${ContentLibraryName}--${CONTENT_LIBRARY_NO} has been routed for Approval
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Content Library Approval Process
    [Arguments]    ${content_data}    ${user_name}    ${password}
    Login To VLMS Application    ${BASE_URL}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Approve    Content Library    Approve Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Click Accept Button And Accept The Popup    Approve Content Library has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Approve Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${radio.approveyes.content.approve.contentlibrary}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ContentLibraryName}-${CONTENT_LIBRARY_NO} Content Library has been Approved
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Navigate To Edit Content Library
    [Arguments]    ${template_group}
    [Documentation]    It is used to Navigate To Approve Template
    Navigate To Module Tab    Content    Edit    Content Library    Select Content Library to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${template_group}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit Content Library
    [Arguments]    ${create_data}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in Edit Content Library
    Navigate To Edit Content Library    ${create_data}[ContentLibraryName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditContentLibraryName' in ${create_data}    Enter Text In Mandatory Fields    BoxName    ${create_data}[EditContentLibraryName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditDescription' in ${create_data}    Enter Text In Mandatory Fields    BoxDesc    ${create_data}[EditDescription]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[EditComments]
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditContentLibraryName]-${CONTENT_LIBRARY_NO} Content Library has been edited    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate Content Library
    [Arguments]    ${create_data}    ${user_name}    ${password}
    [Documentation]    This keyword is to for entering required details in Terminate Content Library
    Navigate To Edit Content Library    ${create_data}[EditContentLibraryName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Action    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TerminateComments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[TerminateComments]
    IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${create_data}[EditContentLibraryName]-${CONTENT_LIBRARY_NO} Content Library has been terminated    ${create_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Deactivate Content Library
    [Documentation]    this keyword used to Deactivate Content Library
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Content Library    ${ContentLibraryName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Edit Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Status    rbtnDeactivate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DeactivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[DeactivateComments]
    IF    'Button' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Content Library Task has been deactivated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Activate Content Library
    [Documentation]    this keyword used to Activate Content Library
    [arguments]    ${tg_data}    ${user_name}    ${password}
    Navigate To Edit Content Library    ${ContentLibraryName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Inactive Content Library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivateComments' in ${tg_data}    Enter Text In Mandatory Fields    Comments    ${tg_data}[ActivateComments]
    IF    'ActivateButton' in ${tg_data}    Select Submit/Reset Button    ${tg_data}[ActivateButton]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign_Prerequisite    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Content Library Task has been activated    ${tg_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Revise Content Library
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Revise Content Library
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting ${LONG_WAIT} seconds
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create}    ${MEDIUM_WAIT}    Create Link is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${link.content.author.content_library.select_task.create}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.select_req}    ${MEDIUM_WAIT}    Select Link is not visible after waiting ${MEDIUM_WAIT} seconds
    END
    IF    'SelectRequirements' in ${content_data}
        Click Element In VLMS    ${link.content.author.content_library.select_task.create.select_req}
        Select Requirements    ${content_data}[SelectRequirements]
    END
    Wait Until Element Is Visible    ${label.contentlibraryNo.content.author.contentlibrary}    ${MEDIUM_WAIT}
    ${CONTENT_LIBRARY_NO}    Get Text    ${label.contentlibraryNo.content.author.contentlibrary}
    Set Test Variable    ${CONTENT_LIBRARY_NO}
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    TestFnTitle    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Prefix' in ${content_data}    Enter Text In Mandatory Fields    TestFnPrefix    ${content_data}[Prefix]
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    BoxName    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        Upload External Document And Verify Success Message    ${content_data}[FileName]
    END
    IF    'ContentLibraryStructure' in ${content_data}    Select Value From Dropdown    ddlTable    ${content_data}[ContentLibraryStructure]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RowDetails1' in ${content_data}
        Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add a row icon is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
        Select Requirements From Content Table And Verify Displayed Details    ${content_data}[RowNo1]    ${content_data}[ContentTableRequirements]
        Enter Details In Content Library Table    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
        Verify Entered Details In The Content Library Grid    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[ApprovalRequired]'=='rdoYes'
        IF    'ApprovalRequired' in ${content_data}    Select Value For Radio Button    check    ${content_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${content_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${content_data}    Select Value From Dropdown with Text    ddlUserType    ${content_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${content_data}[RouteFor]' == 'Peer Review'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${content_data}[Tenure]
            IF    'Comments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[Comments]
            IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} has been routed for review
            Set Test Variable    ${EXPECTED_SUCCESS_MSG}
            Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route External Document for PeerReview/Review/Approval
    [Arguments]    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    It is used to verify and submit the word document
    ${content_type}    Get Variable Value    ${content_author_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}
        Select Value From Dropdown with Text    ddlUserType    ${content_author_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${content_author_data}[RouteFor]'=='Peer Review'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${content_author_data}[Tenure]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Create Audit Trail Details    ${content_author_data}
    IF    '${content_author_data}[ApprovalRequired]'=='rdoYes'
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${ENTITY_ID} for ${entity_name} - ${entity_no} has been routed for ${content_author_data}[RouteFor]
        Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Append User Activities For Audit Trail    ${content_author_data}[ActivityIndex]
        Logout From VLMS Application
        IF    '${content_author_data}[RouteFor]'=='Peer Review'
            Peer Review The Document    ${doc_no}    ${content_author_data}
            Route Document For Review    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
            Review The Document        ${doc_no}    ${content_author_data}    ${user_name}    ${password}
            Route Document For Approval    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
            Approve The Document    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
        ELSE IF    '${content_author_data}[RouteFor]'=='Review'
            Review The Document        ${doc_no}    ${content_author_data}    ${user_name}    ${password}
            Route Document For Approval    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
            Approve The Document    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
        ELSE IF    '${content_author_data}[RouteFor]'=='Approval'
            Approve The Document    ${doc_no}    ${content_author_data}    ${user_name}    ${password}
        END
    ELSE
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Approved
        Verify Document Is Routed For Peer Review/Review/Approval    ${username}    ${password}    ${EXPECTED_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
    END

Peer Review The Document
    [Arguments]    ${doc_no}    ${content_data}
    [Documentation]    Peer Review The Document
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Review Document     ${doc_no}
    IF    '${content_data}[AddAttachment]' == 'Peer Review'
        Navigate To Page Title Tab    Peer Review Document
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Peer Review/Review The Document    Peer Review Document    ${content_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
    Logout From VLMS Application

Route Document For Review
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    TC_31 Route The Document For Review
    Login To VLMS    ${user_name}    ${password}
    Navigate To Author External Document And Select The Task    ${doc_no}
    Navigate To Page Title Tab    Upload Document Authored Externally
    ${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ddlUserType    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Route to Review
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for Review
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex2]
    Logout From VLMS Application

Route QSR Document For Review
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    TC_31 Route The Document For Review
    Login To VLMS    ${user_name}    ${password}
    Navigate To Module Tab    Content    Author    Document    Select Document to Author    
    Search And Select The Value From The Section    ${doc_no}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}
    Navigate To Page Title Tab    Author Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ${content_data}[Route Document For]    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Enter Comments/Description    txtComments    Route to Review
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document authoring task ${doc_no} for ${entity_name} - ${entity_no} has been routed for Review
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route QSR For Review 
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    TC_31 Route The QSR For Review After returing from the creator
    Login To VLMS    ${user_name}    ${password}
    Navigate To Qualification Service Request And Select The Task    ${QSR_ID}
    Navigate To Page Title Tab    Assign Deliverables
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ${content_data}[Route Document For]    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${label.content.Assign_deliverables.Submit}
    Enter Comments with Contains ID   ${textbox.QSR.Assign.deliverables.comments}    Route to Review
    Click Button In VLMS with Contains ID    SubmitFour
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document authoring task ${doc_no} for ${entity_name} - ${entity_no} has been routed for Review
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application        

Review The Document
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    Review The Document
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    IF    '${content_data}[RouteBack]' == 'rbtnYes'
        Select Document From WIP External Documents    ${doc_no}
        Route Back To Author    ${content_data}
        Verify Document Is Edited    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
        Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
        Append User Activities For Audit Trail    ${content_data}[ActivityIndex2]
        Logout From VLMS Application
        Route Document For Review    ${doc_no}    ${content_data}    ${user_name}    ${password}
        Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    END
    Navigate To Document From My Task List    ${doc_no}
    Accept Document And Accept The Popup    ${content_data}[ReviewAcceptMsg]
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
    IF    '${content_data}[AddAttachment]' == 'Review'
        Navigate To Page Title Tab    Review Document
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Peer Review/Review The Document    Review Document    ${content_data}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
    Logout From VLMS Application

Review The QSR deliverable
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    Review The Document
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    IF    '${content_data}[RouteBack]' == 'rbtnYes'
        Select Document From WIP Documents    ${doc_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Route Back To Author    ${content_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Document Is Edited    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
        Logout From VLMS Application
        Route QSR Document For Review    ${doc_no}    ${content_data}    ${user_name}    ${password}
        Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    END
    Navigate To Module Tab    Content    Review    Document    Review Document
    Search And Select The Value From The Section    ${doc_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${content_data}[ReviewAcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Peer Review/Review The Document    Review Document    ${content_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application    

Route QSR Deliverable For Approval
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    TC_45 Route The Document For Approval
    Login To VLMS    ${user_name}    ${password}
    Navigate To Author Internal External Document And Select The Task    ${doc_no}
    Navigate To Page Title Tab    Author Document
    ${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ${content_data}[Route Document For]   Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Route to Approval
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for Approval
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Route Document For Approval
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    TC_45 Route The Document For Approval
    Login To VLMS    ${user_name}    ${password}
    Navigate To Author External Document And Select The Task    ${doc_no}
    Navigate To Page Title Tab    Upload Document Authored Externally
    ${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ddlUserType   Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Route to Approval
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for Approval
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application    

Approve The Document
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    Peer Review The Document
    Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    IF    '${content_data}[RejectApproval]' == 'Yes'
        Navigate To Approve Document    ${doc_no}    ${content_data}[ApproveAcceptMsg]    Approve Document
        Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
        Reject The Approval routed Document    ${doc_no}    ${content_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Document Is Edited    ${APPROVER}    ${APPROVER_PASSWORD}    ${EXP_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
        Append User Activities For Audit Trail    ${content_data}[ActivityIndex2]
        Logout From VLMS Application
        Route Document For Approval    ${doc_no}    ${content_data}    ${user_name}    ${password}
        Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    END
    Navigate To Approve Document    ${DOC_NO}    ${content_data}[ApproveAcceptMsg]    Approve Document
    IF    '${content_data}[AddAttachment]' == 'Approval'
        Navigate To Page Title Tab    Approve Document
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Approve Document    ${content_data}    ${APPROVER}    ${APPROVER_PASSWORD}    ${content_data}[ApprovedData]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Append User Activities For Audit Trail    ${content_data}[ActivityIndex1]
    Logout From VLMS Application

Approve The QSR Deliverable
    [Arguments]    ${doc_no}    ${content_data}    ${user_name}    ${password}
    [Documentation]    Peer Review The Document
    Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
    Navigate To Approve Document    ${DOC_NO}    ${content_data}[ApproveAcceptMsg]    Approve Document
    Accept Document And Accept The Popup    ${content_data}[ApproveAcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Approve Document    ${content_data}    ${APPROVER}    ${APPROVER_PASSWORD}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application    

Reject The Approval routed Document
    [Arguments]    ${doc_no}    ${content_data}
    [Documentation]    Reject The Approval routed Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Approves?    rdoApprovalNO
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    RejectPending    rdoRejectPendingNo
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Approval rejected
    ${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${doc_title}    Get Text    ${label.content.document.doc_title}
    ${description}    Get Text    ${label.content.document.description}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Select Submit/Reset Button    ${content_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been rejected
    Set Test Variable    ${EXP_SUCCESS_MSG}

Navigate To Author External Document And Select The Task
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Document
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}

Navigate To Author Internal External Document And Select The Task
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Document
    Navigate To Module Tab    Content    Author    Document    Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}

Navigate To Qualification Service Request And Select The Task
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Document
    Navigate To Module Tab    Content    Create    Qualification Service Request    Create Qualification Service Request    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}  
    Wait Until Progressbar With IFrame    ${LONG_WAIT}      

Navigate To Review Document
    [Arguments]    ${document_number}
    [Documentation]    It is used to Navigate To Review Document and Edit the document
    Navigate To Module Tab    Content    Review    Document    Review Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}

Navigate To Mass Upload External Document
    [Documentation]    This keyword is used to navigate to the mass upload document authored externally page
    Navigate To Module Tab    Content    Author    Mass Upload External    Select Saved Documents to Upload Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Entities For Mass Upload Document Authoring
    [Arguments]    ${massupload_data}
    [Documentation]    This keyword is used to Select Entities For Mass Upload Document Authoring
    ${label.conetnt.author.massupload.selectentities.expand.category}    Update Dynamic Value    ${label.conetnt.author.massupload.selectentities.expand.category/subcategory}    ${massupload_data}[Category]
    Wait Until Element Is Visible    ${label.conetnt.author.massupload.selectentities.expand.category}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.conetnt.author.massupload.selectentities.expand.category}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.conetnt.author.massupload.selectentities.expand.subcategory}    Update Dynamic Value    ${label.conetnt.author.massupload.selectentities.expand.category/subcategory}    ${massupload_data}[SubCategory]
    Wait Until Element Is Visible    ${label.conetnt.author.massupload.selectentities.expand.subcategory}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.conetnt.author.massupload.selectentities.expand.subcategory}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${splited_entity}    Split String    ${massupload_data}[Entities]    |
    ${count}    Get Length    ${splited_entity}
    FOR    ${key}    IN RANGE    0    ${count}
        ${updated.checkbox.conetnt.author.massupload.selectentities.entity}    Update Dynamic Value    ${checkbox.conetnt.author.massupload.selectentities.entity}    ${splited_entity}[${key}]
        Wait Until Element Is Visible    ${updated.checkbox.conetnt.author.massupload.selectentities.entity}    ${MEDIUM_WAIT}
        Click Element In VLMS    ${updated.checkbox.conetnt.author.massupload.selectentities.entity}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Content Types For Mass Upload Document Authoring
    [Arguments]    ${massupload_data}
    [Documentation]    This keyword is used to Select Content Types For Mass Upload Document Authoring
    ${splited_ct}    Split String    ${massupload_data}[ContentTypes]    |
    ${count}    Get Length    ${splited_ct}
    FOR    ${key}    IN RANGE    0    ${count}
        ${updated.checkbox.conetnt.author.massupload.select.contenttype}    Update Dynamic Value    ${checkbox.conetnt.author.massupload.select.contenttype}    ${splited_ct}[${key}]
        Click Element In VLMS    ${updated.checkbox.conetnt.author.massupload.select.contenttype}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Target Date For Table
    # robocop: disable=too-many-arguments
    [Arguments]    ${option}    ${calendar_id}    ${year_id}=none    ${month_id}=none    ${year}=none    ${month}=none    ${target_date}=none
    [Documentation]    It is used to select the target date based on selected Option as 'Today' or 'Custom'
    IF    '${option}'=='Today'
        Select Today Date From Calendar For Table    ${calendar_id}    
    ELSE IF    '${option}'=='Custom'
        Select Custom Date From Calendar For Table    ${calendar_id}    ${year_id}    ${month_id}    ${year}    ${month}    ${target_date}
    END

Select Today Date From Calendar For Table
    [Arguments]    ${calendar_id}
    [Documentation]    Select Today Date From Calendar
    ${button.calendar.newtoday_date}    Update Dynamic Value    ${button.calendar.today_date}    ${calendar_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.calendar.newtoday_date}    ${MEDIUM_WAIT}    Today date in Calendar is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.calendar.newtoday_date}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Custom Date From Calendar For Table
    [Arguments]    ${calendar_id}    ${year_id}    ${month_id}    ${year}    ${month}    ${target_date}
    [Documentation]    It is used to select custom day, month and year from dropdowns
    ${dropdown.calendar.newyear}    Update Dynamic Value    ${dropdown.massupload.calendar.year/month}    ${year_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${dropdown.calendar.newyear}    ${MEDIUM_WAIT}    Year dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select From List By Label    ${dropdown.calendar.newyear}    ${year}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${dropdown.calendar.newmonth}    Update Dynamic Value    ${dropdown.massupload.calendar.year/month}    ${month_id}
    Select From List By Label    ${dropdown.calendar.newmonth}    ${month}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${button.calendar.date.newoptions}    Update Dynamic Values    ${button.massupload.calendar.date.options}    ${target_date}    ${calendar_id}
    Click Element In VLMS    ${button.calendar.date.newoptions}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Upload External Document For Mass Upload And Verify Success Message
    [Arguments]    ${file_name}    ${index}
    [Documentation]    This keyword is used to upload external document and Verify the success message
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Choose File    (${textbox.attachments.browse.input})[${index}]    ${EXECDIR}\\ImportFiles\\${file_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${label.document.attachments.add.upload_attachment.status}
    Verify Notification Popup    Uploaded Successfully    btnConfirmOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details In Mass Upload Document Authored Externally
    [Arguments]    ${massupload_data}
    [Documentation]    This keyword is used to Enter Details In Mass Upload Document Authored Externally
    Wait Until Element Is Visible    ${label.massupload.create}    ${MEDIUM_WAIT}
    Select Entities For Mass Upload Document Authoring    ${massupload_data}
    Select Content Types For Mass Upload Document Authoring    ${massupload_data}
    Click Element In VLMS    ${button.content.author.massupload.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.massupload.saveddocumnet.grid}    ${MEDIUM_WAIT}
    ${text_doc_count}    Get Text    ${label.massupload.saveddocumnet.grid}
    ${doc_count}    Convert To Integer    ${text_doc_count}
    Wait Until Element Is Visible    ${label.massupload.saveddocumnet.grid.expand}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.massupload.saveddocumnet.grid.expand}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${index}    Set Variable    1
    FOR    ${key}    IN RANGE    0    ${doc_count}
        wait until time    1
        Input Text    (${textbox.content.massupload.title})[${index}]    ${massupload_data}[DocumentTitle]
        Input Text    (${textbox.content.massupload.description})[${index}]    ${massupload_data}[Description]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Calendar Icon In Vlms    (${button.content.massupload.calender})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Target Date For Table    ${massupload_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${massupload_data}[Year]    ${massupload_data}[Month]    ${massupload_data}[Date]
        Upload External Document For Mass Upload And Verify Success Message    ${massupload_data}[FileName]    ${index}
        ${updated.radiobutton.content.authoring.massupload.assignment}    Update Dynamic Value    ${radiobutton.content.authoring.massupload.assignment}    ${massupload_data}[OriginalAuthor]
        Click Element In VLMS    (${updated.radiobutton.content.authoring.massupload.assignment})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${updated.radiobutton.content.authoring.massupload.approval}    Update Dynamic Value    ${radiobutton.content.authoring.massupload.approval}    ${massupload_data}[ApprovalRequired?]
        Click Element In VLMS    (${updated.radiobutton.content.authoring.massupload.approval})[${index}]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${index}    Evaluate    ${index}+1
    END
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${checkbox.conetnt.author.massupload.selectall}
    IF    '${status}' == 'False'    Javascript Click    ${checkbox.conetnt.author.massupload.selectall}
    Enter Comments/Description    txtComments    ${massupload_data}[Comments]
    Select Submit/Reset Button    ${massupload_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    External Mass Upload Document has been completed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}

Verify Attachment in Inventory
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Click Button In VLMS    ${doc_id}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.entity.approved_status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.home.inventory.AuditTrial}    ${MEDIUM_WAIT}
    Select The Section    Additional Information
    Navigate To Page Title Tab    Attachments
    Wait Until Element Is Visible     ${label.home.inventory.auditTrail.attachmentTitle}    ${MEDIUM_WAIT}
    ${actual_status}    Get Text    ${label.home.inventory.auditTrail.attachmentTitle}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Verify Audit Trail in Inventory
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Click Button In VLMS    ${doc_id}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.entity.approved_status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${label.home.inventory.AuditTrial}    ${MEDIUM_WAIT}
    Select The Section    Additional Information
    Navigate To Page Title Tab    Audit Trail
    Wait Until Element Is Visible     ${label.home.inventory.auditTrail.ItemAction}    ${MEDIUM_WAIT} 
    ${actual_status}    Get Text    ${label.home.inventory.auditTrail.ItemAction}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Enter Details to Revise External Author Document
    [Arguments]    ${content_author_data}    ${doc_no}    ${user_name}    ${password}
    [Documentation]    This keyword is used to enter details in author external document and submit
    IF    'AuthoringFor' in ${content_author_data}    Select Value For Radio Button    DevFor    ${content_author_data}[AuthoringFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${content_author_data}    Select Value For Radio Button    DocType    ${content_author_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FolderName' in ${content_author_data}    Select Value From Dropdown    ddlListSiteFolder    ${content_author_data}[FolderName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${content_author_data}
        Select Entity    ${content_author_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Select Entity    ${ENTITY}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with first value    ddDocument
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'InitiateAs' in ${content_author_data}    Select Value For Radio Button    DeliverableType    ${content_author_data}[InitiateAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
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
    IF    'SaveDraft' in ${content_author_data}
        Click Button In VLMS    Save Draft
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Saved External Document Success Message    ${content_author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        RETURN
    END

Enter Details to Addendum External Author Document
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to enter details in addendum external document and submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthoringFor' in ${content_author_data}    Select Value For Radio Button    DevFor    ${content_author_data}[AuthoringFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TaskType' in ${content_author_data}    Select Value For Radio Button    DocType    ${content_author_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FolderName' in ${content_author_data}    Select Value From Dropdown    ddlListSiteFolder    ${content_author_data}[FolderName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Entity' in ${content_author_data}
        Select Entity    ${content_author_data}[Entity]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Select Entity    ${ENTITY}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
    Select Value From Dropdown with first value    ddDocument
    IF    'InitiateAs' in ${content_author_data}    Select Value For Radio Button    DeliverableType    ${content_author_data}[InitiateAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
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
    IF    'SaveDraft' in ${content_author_data}
        Click Button In VLMS    Save Draft
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Saved External Document Success Message    ${content_author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        RETURN
    END

Select Document From Vault
    [Arguments]    ${site}    ${tree_view}    ${entity_nme}    ${index}
    [Documentation]    Is is used to expand the tree view
    Expand Tree View for Document from Vault    ${site}    trvEntityFrom    ${tree_view}    ${entity_nme}
    ${updated.checkbox.bind.document.fromvault.documentno}    Update Dynamic Value    ${checkbox.bind.document.fromvault.documentno}    ${index}
    Wait Until Element Is Visible    ${updated.checkbox.bind.document.fromvault.documentno}    ${MEDIUM_WAIT}
    ${documnet_no}    Get Text    ${updated.checkbox.bind.document.fromvault.documentno}
    Set Suite Variable    ${documnet_no}
    Click Element In VLMS    ${updated.checkbox.bind.document.fromvault.documentno}

Select Entity For Document To Vault
    [Arguments]    ${site}    ${tree_view}    ${entity_nme}
    [Documentation]    Is is used to expand the tree view
    Expand Tree View for Document from Vault    ${site}    trvEntityTo    ${tree_view}    ${entity_nme}
    ${updated.checkbox.bind.document.tovault.entity}    Update Dynamic Value    ${checkbox.bind.document.tovault.entity}    ${entity_nme}
    Wait Until Element Is Visible    ${updated.checkbox.bind.document.tovault.entity}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${updated.checkbox.bind.document.tovault.entity}

Expand Tree View for Document from Vault
    [Arguments]    ${site}    ${locator}    ${tree_view}    ${entity_nme}=none
    [Documentation]    Is is used to expand the tree view
    Wait Until Time    3
    @{splitted_tree_view}    Split String    ${tree_view}    ,
    ${tree_view_count}    Get Length    ${splitted_tree_view}
    ${icon.inventory.tree_view.newplus.site}    Update Dynamic Values    ${icon.bind.document.fromvault.tree_view.plus}    ${locator}    ${site}
    Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus.site}    ${MEDIUM_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Time    3
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus.site}
    IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus.site}
    FOR    ${key}    IN RANGE    0    ${tree_view_count}
        IF    '${splitted_tree_view}[${key}]'=='$'
            ${icon.inventory.tree_view.newplus}    Update Dynamic Values    ${icon.bind.document.fromvault.tree_view.plus}    ${locator}    ${entity_nme}
            Wait Until Time    1
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        ELSE
            ${icon.inventory.tree_view.newplus}    Update Dynamic Values    ${icon.bind.document.fromvault.tree_view.plus}    ${locator}    ${splitted_tree_view}[${key}]
            Wait Until Time    3
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        END
    END

Bind Task For Document
    [Arguments]    ${bind_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to enter details in bind task for document
    ${index}    Set Variable    1
    IF    'TaskType' in ${bind_data}    Select Value For Radio Button    TaskType    ${bind_data}[TaskType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Bind' in ${bind_data}    Select Value From Dropdown    AssociateType    ${bind_data}[Bind]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BindTaskName' in ${bind_data}    Enter Text In Mandatory Fields    AssociateEntityName    ${bind_data}[BindTaskName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ActivityType' in ${bind_data}    Select Value For Radio Button    BindDocument    ${bind_data}[ActivityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'BindAs' in ${bind_data}    Select Value For Radio Button    BindCopy    ${bind_data}[BindAs]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SelectDocumentType' in ${bind_data}    Select Value For Radio Button    ValTypeCheck    ${bind_data}[SelectDocumentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Document From Vault    ${SITE_NAME}    ${bind_data}[DocumentfromLibraryTreeView]    ${bind_data}[Entity/EntityType]    ${index}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Entity For Document To Vault    ${SITE_NAME}    ${bind_data}[DocumentToLibraryTreeView]    ${bind_data}[Entity/EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${button.content.bind.document.vault.add}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Verify Notification Popup    Documents are already bound to the following selected entities Pipette-Operational Qualification.    val1_btnErrorAlertPopok
    IF    '${status}' == 'True'
        WHILE    '${status}' == 'True'
            ${updated.checkbox.bind.document.fromvault.documentno}    Update Dynamic Value    ${checkbox.bind.document.fromvault.documentno}    ${index}
            Click Element In VLMS    ${updated.checkbox.bind.document.fromvault.documentno}
            ${index}    Evaluate    ${index}+1
            ${index}    Convert To String    ${index}
            ${updated.checkbox.bind.document.fromvault.documentno}    Update Dynamic Value    ${checkbox.bind.document.fromvault.documentno}    ${index}
            Click Element In VLMS    ${updated.checkbox.bind.document.fromvault.documentno}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Click Element In VLMS    ${button.content.bind.document.vault.add}
            ${status}    Run Keyword And Return Status    Verify Notification Popup    Documents are already bound to the following selected entities Pipette-Operational Qualification.    val1_btnErrorAlertPopok
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.create.bind_task.header_id}    ${MEDIUM_WAIT}    Bind task header is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${bind_task_id}    Get Text    ${label.create.bind_task.header_id}
    ${BIND_TASK_NO}    Remove String    ${bind_task_id}    <    >
    Set Test Variable    ${BIND_TASK_NO}
    IF    'ApprovalRequired' in ${bind_data}    Select Value For Radio Button    Approval    ${bind_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${bind_data}    Select Value From Dropdown    WorkFlow    ${bind_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteTaskFor' in ${bind_data}    Select Value From Dropdown    WorkflowTransfer    ${bind_data}[RouteTaskFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${bind_data}    Enter Text In Mandatory Fields    Comment    ${bind_data}[Comments]
    IF    'Button' in ${bind_data}    Select Submit/Reset Button    ${bind_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Bound Document cannot be unbound “Continue Yes/No"    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Bound Document cannot be unbound “Continue Yes/No"    btnDiscussionAlertOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Bind Task - ${bind_data}[BindTaskName] for ${BIND_TASK_NO} has been routed for Approval
    RETURN    ${EXPECTED_MESSAGE}

Navigate To Create Historical Document
    [Documentation]    This keyword is used to navigate to the Author Historical Document page
    Navigate To Module Tab    Content    Author    Historical Document    Author Historical Document    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Author Historical Document
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Historical Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Table Dropdown    ${content_author_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[DocumentTitle]
    IF    'RecNo' in ${content_author_data}    Enter Text In Mandatory Fields    RecNo    ${content_author_data}[RecNo]
    IF    'Description' in ${content_author_data}    Enter Text In Mandatory Fields    RecDesc    ${content_author_data}[Description]
    ${bind_task_id}    Get Text    ${label.create.author.historical.document.header_id}
    ${DocNO}    Remove String    ${bind_task_id}    Author Historical Document<    >
    Set Test Variable    ${DocNO}
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Historical Document record created
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${content_author_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Historical Document Approved Status
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.historical.document.code}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Get Text    ${label.home.inventory.historical.document.code}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Navigate To Edit Historical Document
    [Arguments]    ${doc_id}
    [Documentation]    This keyword is used to navigate to Edit or Terminate Historical Documnet page
    Navigate To Module Tab    Content    Edit    Historical Document    Select Historical Document Record to Edit    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Edit Historical Document
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Historical Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Tablemap    rbtnEdit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'EditTitle' in ${content_author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${content_author_data}[EditTitle]
    IF    'EditRecNo' in ${content_author_data}    Enter Text In Mandatory Fields    RecNo    ${content_author_data}[EditRecNo]
    IF    'EditDescription' in ${content_author_data}    Enter Text In Mandatory Fields    RecDesc    ${content_author_data}[EditDescription]
    ${bind_task_id}    Get Text    ${label.create.author.historical.document.header_id}
    ${EditDocNO}    Remove String    ${bind_task_id}    Edit Historical Document<    >
    Set Test Variable    ${EditDocNO}
    IF    'EditComments' in ${content_author_data}    Enter Text In Mandatory Fields    Comments    ${content_author_data}[EditComments]
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Historical Document record edited
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${content_author_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Terminate Historical Document
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Historical Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Tablemap    rbtnTerminate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${bind_task_id}    Get Text    ${label.create.author.historical.document.header_id}
    ${EditDocNO}    Remove String    ${bind_task_id}    Edit Historical Document<    >
    Set Test Variable    ${EditDocNO}
    IF    'TerminateComments' in ${content_author_data}    Enter Text In Mandatory Fields    Comments    ${content_author_data}[TerminateComments]
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Terminated document record will be removed from the system. Do you wish to continue?    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Terminated document record will be removed from the system. Do you wish to continue?    Button1
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    Historical Document record terminated
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${content_author_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Navigate To Create Document Metadata
    [Documentation]    This keyword is used to navigate to the Create Document Metadata page
    Navigate To Module Tab    Content    Create    Document Metadata    Create Document Metadata    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details For Create Document Metadata
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Create Document Metadata
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${label.content.create.document.metadata.entity_search}
    Wait Until Time    2
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Input Text    ${label.content.create.document.metadata.entity_search}    ${content_author_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${content_author_data}[Entity]
    Wait Until Element Is Visible    ${label.content.assign.document.initiate.newentity}    ${MEDIUM_WAIT}    ${content_author_data}[Entity] message is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.assign.document.initiate.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ContentType' in ${content_author_data}    Select Value From Dropdown    ddlValidationType    ${content_author_data}[ContentType]
    IF    'MetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[MetadataForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible        ${label.content.document.metadata.author.docno}    ${MEDIUM_WAIT}
    ${Meta_Doc_No}    Get Text    ${label.content.document.metadata.author.docno}
    Set Suite Variable    ${Meta_Doc_No}
    Click Element In VLMS    ${checkbox.content.document.metadata.author.doc}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${content_author_data}    Select Submit/Reset Button    ${content_author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    Document Metadata has been created
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${content_author_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Document MetaData Status
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.home.inventory_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.approved.documentmetadata}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Get Text    ${label.home.inventory.approved.documentmetadata}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Navigate To Create Qualification Service Request
    [Documentation]    This keyword is used to navigate to the Create Document Metadata page
    Navigate To Module Tab    Content    Create    Qualification Service Request    Create Qualification Service Request    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Create
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2

Navigate To Create Qualification Service Request And Select The QSR ID
    [Arguments]    ${Value}
    [Documentation]    This keyword is used to navigate to the Create Document Metadata page
    Navigate To Module Tab    Content    Create    Qualification Service Request    Create Qualification Service Request    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${Value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Enter Details in Editing Qualification Service Request
    [Documentation]    This keyword is used to Enter Details in Editing Qualification Service Request
    [Arguments]    ${content_author_data}
    Qualification Service Request Initiation Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Editing The Qualification Service Request Entity Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Deliverables Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Details in Qualification Service Request
    [Documentation]    This keyword is used to Enter Details in Qualification Service Request
    [Arguments]    ${content_author_data}
    Qualification Service Request Initiation Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Entity Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Deliverables Details    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Initiation Details
    [Documentation]    This keyword is used to Enter Initiation Details of Qsr 
    [Arguments]    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${QSR_ID}    Get Text    ${label.content.QSR.id}
    Set Suite Variable    ${QSR_ID}
    Input Text    ${textbox.content.QSR.name}    ${content_author_data}[QSR_Name]
    Input Text    ${textbox.content.QSR.description}    Qualification Service Request
    Wait Until Element Is Visible    ${label.content.QSR.date}    ${MEDIUM_WAIT}
    Click Calendar Icon In Vlms    ${label.content.QSR.date}
    Select Target Date    ${content_author_data}[TargetDateType]    UltraWebTab1_TabPanel1_txtTargetDate    UltraWebTab1_TabPanel1_txtTargetDate_DrpPnl_Calendar1_506    UltraWebTab1_TabPanel1_txtTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    Select Value From Dropdown    ddlQsrForm   ${content_author_data}[QSR_Form]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.QSR.Form}    ${MEDIUM_WAIT}
    select frame    ${iframe.QSR.Form}
    Wait Until Element Is Visible    ${textfied.QSR.Form.textarea}    ${MEDIUM_WAIT}
    Input Text    ${textfied.QSR.Form.textarea}    ${content_author_data}[Form Decription]
    Switch To Parent Frame
    Wait Until Element Is Visible    ${label.content.Qsr.Initiation.next}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.Qsr.Initiation.next}
    Verify Confirmation Popup    Qualification Service Request ${content_author_data}[QSR_Name] for ${QSR_ID} has been saved     btnMessageOk
    ${QSR_Name}    Set Variable    ${content_author_data}[QSR_Name] 
    Set Suite Variable    ${QSR_Name}  

Qualification Service Request Entity Details
    [Documentation]    This keyword is used to Enter Entity Details of Qsr
    [Arguments]    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio   ${content_author_data}[EntityNew/Existing] 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}   
    Select Value From Dropdown    ddlCategory    ${content_author_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlSubCategory-container   ${content_author_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    input text    ${textbox.content.Qsr.entity.name}    ${content_author_data}[QSR_Entity]
    Select Value From Dropdown    ddlEntityType-container     ${content_author_data}[QSR_EntityType]
     ${QSR_EntityType}    Set Variable    ${content_author_data}[QSR_Entity]
    Set Suite Variable    ${QSR_EntityType}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    input text    ${textbox.content.Qsr.entitytype.number}    ${content_author_data}[QSR_Entity]
    Wait Until Element Is Visible    ${label.content.Entity.details.next}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.Entity.details.next}
    Verify Confirmation Popup    Entity ${content_author_data}[QSR_Entity] - ${content_author_data}[QSR_Entity] created and associated with Qualification Service Request ${QSR_ID} successfully    btnMessageOk
    ${QSR_Entity}    Set Variable    ${content_author_data}[QSR_Entity]
    Set Suite Variable    ${QSR_Entity}

Editing The Qualification Service Request Entity Details
    [Documentation]    This keyword is used to Enter Editing details of Entity Details in Qsr
    [Arguments]    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    radio   ${content_author_data}[EntityNew/Existing] 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}   
    Select Value From Dropdown    ddlCategory    ${content_author_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlSubCategory-container   ${content_author_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    input text    ${textbox.content.Qsr.entity.name}    ${content_author_data}[Edit_EntityName]
    Select Value From Dropdown    ddlEntityType-container     ${content_author_data}[QSR_EntityType]
    ${QSR_EntityType}    Set Variable    ${content_author_data}[QSR_Entity]
    Set Suite Variable    ${QSR_EntityType}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    input text    ${textbox.content.Qsr.entitytype.number}    ${content_author_data}[Edit_EntityNo]
    Wait Until Element Is Visible    ${label.content.Entity.details.next}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.Entity.details.next}
    Verify Confirmation Popup    Entity ${content_author_data}[QSR_Entity] - ${content_author_data}[QSR_Entity] created and associated with Qualification Service Request ${QSR_ID} successfully    btnMessageOk
    ${QSR_Entity}    Set Variable    ${content_author_data}[QSR_Entity]
    Set Suite Variable    ${QSR_Entity}    

Qualification Service Request Deliverables Details
    [Documentation]    This keyword is used to Enter Deliverables Details of Qsr
    [Arguments]    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_author_data}[QSR_Deliverables]'== 'Nil'
        IF    'Assign' in ${content_author_data}    Select Value For Radio Button    rbtnAssignNo     ${content_author_data}[Assign]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            @{splited_deliverables}    Split String    ${content_author_data}[QSR_Deliverables]    ,
            ${count}    Get Length    ${splited_deliverables}   
            FOR    ${key}    IN RANGE    ${count}
                ${deliverable}    set variable    ${splited_deliverables}[${key}]
                ${Qsr.checkbox.deliverable}    Update Dynamic Value    ${label.Qsr.checkbox.selection}    ${deliverable}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}
                Select Checkbox    ${Qsr.checkbox.deliverable}
                Wait Until Progressbar With IFrame    ${LONG_WAIT}   
            END  
    END 
    IF    'Assign' in ${content_author_data}    Select Value For Radio Button    rbtnAssignNo     ${content_author_data}[Assign]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.deliverables.next}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.deliverables.next}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Deliverable has been Saved    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}  

Assign Document Authoring in QSR
    [Documentation]    This keyword is used to Assign Document Authoring in QSR
    [Arguments]    ${assign_document_data}    ${user_name}    ${password}
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task to Assign    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'AuthoringWith' in ${assign_document_data}    Select Value For Radio Button    DocType    ${assign_document_data}[AuthoringWith]
    IF    'QSRTemplate' in ${assign_document_data}    Select Value From Dropdown   Template    ${assign_document_data}[QSRTemplate]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assign_doc.default_content_type}    ${MEDIUM_WAIT}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    Set Test Variable    ${content_type}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    Set Test Variable    ${ENTITY_NAME}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Set Test Variable    ${ENTITY_NO}
    IF    'DocumentTitle' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDocumentTitle    ${assign_document_data}[DocumentTitle]
    IF    'Description' in ${assign_document_data}    Enter Text In Mandatory Fields    BoxDescription    ${assign_document_data}[Description]
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    Set Test Variable    ${doc_no}
    IF    'TargetDateType' in ${assign_document_data}
        Wait Until Element Is Visible    ${icon.content.assign_doc.calendar}    ${MEDIUM_WAIT}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${assign_document_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${assign_document_data}[Year]    ${assign_document_data}[Month]    ${assign_document_data}[Date]
    END
    IF    'EntityNames' in ${assign_document_data}    Include Additional Entities    ${assign_document_data}[EntityNames]    ${assign_document_data}[BindAs]
    IF    'EnableDecisionTree' in ${assign_document_data}    Enable/Disable Decision Tree Action    ${assign_document_data}[EnableDecisionTree]    ${assign_document_data}[SelectDecisionTree]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Assignment' in ${assign_document_data}    Choose Assignee Type    ${assign_document_data}[Assignment]    ${assign_document_data}[AssignTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${assign_document_data}    Select Work Flow    ${assign_document_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel1' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl02_ddlS    ${assign_document_data}[SerialorParallel1]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SerialorParallel2' in ${assign_document_data}    Select Value From Dropdown    select2-vgw_grvReview_ctl03_ddlS    ${assign_document_data}[SerialorParallel2]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Button' in ${assign_document_data}    Select Submit/Reset Button    ${assign_document_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
     ${EXPECTED_MESSAGE}    Set Variable   ${content_type} document authoring task ${doc_no} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to
    #${EXPECTED_MESSAGE}    Set Variable   ${content_type} document authoring task ${doc_no} for ${ENTITY_NAME} - ${ENTITY_NO} has been Assigned to ${LOGGEDIN_USER}
    Verify Confirmation Popup    ${EXPECTED_MESSAGE}    ${assign_document_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    
Navigate To Author Document And Review document with Content Generation Tags
    [Arguments]    ${content_data}    ${document_number}    ${user_name}    ${password}
    [Documentation]    It is used to Navigate To Document And Review document with Content Generation Tags
    Navigate To Module Tab    Content    Author    Document    Select Document to Author
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${document_number}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}
    Navigate To Page Title Tab    Content Generation
    Click Button In VLMS    Decision Tree
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Answers For Questions In Author Content Gerneration Decision Tree    ${content_data}   ${content_data}[Answers]    ${content_data}[Button]
    Wait Till Loading Icon Is Invisible    ${label.status_popup}
    Wait Until Element Is Visible    ${label.author.content.generation.status}    ${MEDIUM_WAIT}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Generate Content Library
    Navigate To Page Title Tab    ${doc_no}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}    ${LONG_WAIT}    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}    ${LONG_WAIT}    ${LONG_WAIT}
    Scroll Down In Document    30
    Wait Until Time    2
    Navigate To Page Title Tab    Author Document
    #${content_type}    Get Variable Value    ${content_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Element Is Visible    ${checkbox.content.author.doc.confirm_routing}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Select Value From Dropdown with Text   ${content_data}[Route Document For]    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments/Description    txtComments    Route to Review
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for Review
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application


Add WorkFlow in DM SP4
    [Arguments]    ${release_plan_data}
    [Documentation]    It is used to add workflow for deliverables
    IF    'Groups' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvAuthor_ctl02_ddlgrdGroup_chosen    ${release_plan_data}[Groups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Resources' in ${release_plan_data}    Select Multiple Values From A Dropdown List    DMRPWfusers_grvAuthor_ctl02_ddlgrdGroupUsers_chosen    ${AVAILABLE_GROUP_USERS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Responsibility' in ${release_plan_data}    Select Value From Dropdown     DMRPWfusers_grvAuthor_ctl02_ddlResponsibility-container    ${release_plan_data}[Responsibility]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewerGroups' in ${release_plan_data}    Select Value From Dropdown    DMRPWfusers_grvReview_ctl02_ddlgrdGroup-container    ${release_plan_data}[ReviewerGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewerUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List for Select Tag    DMRPWfusers_grvReview_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ReviewSerial/Parallel' in ${release_plan_data}    Select Value From Dropdown     DMRPWfusers_grvReview_ctl02_ddlSerial-container    ${release_plan_data}[ReviewSerial/Parallel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproverGroups' in ${release_plan_data}    Select Value From Dropdown    DMRPWfusers_grvApprove_ctl02_ddlgrdGroup-container    ${release_plan_data}[ApproverGroups]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproverUsers' in ${release_plan_data}    Select Multiple Values From A Dropdown List for Select Tag    DMRPWfusers_grvApprove_ctl02_ddlgrdGroupUsers    ${AVAILABLE_GROUP_USERS}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApproveSerial/Parallel' in ${release_plan_data}   Select Value From Dropdown     DMRPWfusers_grvApprove_ctl02_ddlSerial-container    ${release_plan_data}[ApproveSerial/Parallel]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.design.release_plan.work_flow.applicable_for_all}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible   ${button.design.release_plan.save}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.design.release_plan.save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Success Message   Workflow Details Saved Successfully    btnRPWfAlert
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Deliverable with Review,Route Back To Creator and Approval
    [Documentation]    This keyword used to Review,Route Back To Creator and Approval   
    [Arguments]    ${QSR_data}    ${Username}    ${User_Password}    
    Assign Document Authoring in QSR    ${QSR_data}    ${Username}    ${User_Password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Author Document And Review document with Content Generation Tags    ${QSR_data}    ${QSR_Entity}    ${Username}    ${User_Password}
    Review The QSR deliverable    ${QSR_Entity}    ${QSR_data}   ${Username}    ${User_Password}
    Route QSR Deliverable For Approval    ${QSR_Entity}    ${QSR_data}   ${Username}    ${User_Password}
    Approve The QSR Deliverable    ${DOC_NO}    ${QSR_data}   ${Username}    ${User_Password}

Qualification Service Request Route To Review
    [Documentation]    This keyword used to Route For Review the Qsr 
    [Arguments]    ${QSR_data}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Create Qualification Service Request And Select The QSR ID    ${QSR_ID} 
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${QSR_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${QSR.Deliverable.Status}    ${MEDIUM_WAIT}
    ${Document_Status}    Get Text    ${QSR.Deliverable.Status} 
    Run Keyword And Continue On Failure    Verify String Should Be Equal     ${QSR_data}[Status]    ${Document_Status} 
    IF    'QSR_Approval' in ${QSR_data}    Select Value For Radio Button    rbtnApprovalYes    ${QSR_data}[QSR_Approval]
    IF    'WorkFlow' in ${QSR_data}    Select Value From Dropdown    ddlWorkFlow    ${QSR_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ${QSR_data}[Route Document For]    Review
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.Assign_deliverables.Submit}     ${MEDIUM_WAIT}    Assign Deliverables Submit Button is not Visble After ${MEDIUM_WAIT} in Seconds
    Click Element In VLMS    ${label.content.Assign_deliverables.Submit}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${QSR_RouteForReview}    Set Variable    Qualification Service Request ${QSR_Entity} for ${QSR_ID} has been routed for review
    Verify Document Is Routed For Peer Review/Review/Approval    ${USER}    ${USER_PASSWORD}    ${QSR_RouteForReview}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Qualification Service Request Route Back to Creator And Reviewed
    [Documentation]    This keyword used to Route Back to Creator And Reviewed
    [Arguments]    ${content_data}    ${QSR_ID}    ${user_name}    ${password}
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    IF    '${content_data}[RouteBack_QSR]' == 'rbtnYes'
        Navigate To Module Tab    Content    Edit   Qualification Service Request    Edit Qualification Service Request
        Search And Select The Value From The Section    ${QSR_ID}
        Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
        Wait Until Element Is Visible     ${QSR.Deliverable.Status}    ${MEDIUM_WAIT}
        Route Back QSR To Author    ${content_data}
        Verify Document Is Edited    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
        Logout From VLMS Application
        Route QSR For Review    ${doc_no}    ${content_data}    ${user_name}    ${password}
        Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    END
    Navigate To Module Tab    Content    Review    Qualification Service Request    Review Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${QSR.Deliverable.Status}    ${MEDIUM_WAIT}
    Accept Document And Accept The Popup    ${content_data}[Review_QSRAcceptMessage]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Peer Review/Review The QSR    Review Document    ${content_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Document Is Reviewed    ${REVIEWER}    ${REVIEWER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

QSR Route To Approval
    [Documentation]    This keyword used to Qsr Route for approval 
    [Arguments]     ${content_data}    ${doc_no}    ${user_name}    ${password}
    Login To VLMS    ${user_name}    ${password}
    Navigate To Create Qualification Service Request And Select The QSR ID    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown with Text   ${content_data}[Route Document For]   Approval
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments with Contains ID    Comments    Route to Approval
    Click Button In VLMS with Contains ID  SubmitFour
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Qualification Service Request ${ENTITY_NAME} for ${QSR_ID} has been routed for approval
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application    

Qualification Service Request Route For Approval
    [Arguments]     ${content_data}    ${doc_no}    ${user_name}    ${password}
    [Documentation]    Route The QSR For Approval
    QSR Route To Approval    ${content_data}    ${doc_no}    ${user_name}    ${password}
    IF    '${content_data}[Approval_Reject]'=='rbtnApproveNo'
        Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
        Navigate To Approve QSR    ${content_data}    ${QSR_ID}
        Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
        Wait Until Element Is Visible     ${QSR.Deliverable.Status}    ${MEDIUM_WAIT}
        Accept Document And Accept The Popup    ${content_data}[Approve_QSRAcceptMessage]
        Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
        Wait Until Element Is Visible     ${QSR.Deliverable.Status}    ${MEDIUM_WAIT}
        Select Value For Radio Button    Approves?    rbtnApproveNo
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments with Contains ID   txtComments    Approval rejected
        Click Button In VLMS with Contains ID   ${content_data}[SubmitQSR]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${ENTITY_NAME} for ${QSR_ID} has been rejected
        Set Test Variable    ${EXP_SUCCESS_MSG}
        Verify Document Is Routed For Peer Review/Review/Approval     ${APPROVER}    ${APPROVER_PASSWORD}    ${EXP_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
        QSR Route To Approval    ${content_data}    ${doc_no}    ${user_name}    ${password}
    END

 Navigate To Approve QSR
    [Arguments]    ${content_data}    ${doc_id}
    [Documentation]    It is used to navigate to Approve Document page
    Navigate To Module Tab    Content    Approve    Qualification Service Request    Approve Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]    
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Tranfer The Task Reject And Approve
    [Arguments]    ${content_data}    ${doc_no}    ${user_name}    ${password}
    [Documentation]   Tranfer The Task Reject And Approve
    Transfer QSR to USER    ${content_data}    ${QSR_ID}    ${user_name}    ${password}
    Login To VLMS    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    Navigate To Approve QSR    ${content_data}    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${content_data}[Approve_QSRAcceptMessage]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[Accept_TransferedTask?]'=='rbtnTransferAcceptNo'
        Reject Transfer Task     ${content_data}    ${TRANSFER_USER}    ${TRANSFER_USER_PASSWORD}
    END
    Login To VLMS    ${REVIEWER}    ${REVIEWER_PASSWORD}
    Navigate To Approve QSR    ${content_data}    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value For Radio Button    Approves?    ${content_data}[Approval_Accept]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments with Contains ID   txtComments    Approval Accepted
    Click Button In VLMS with Contains ID   ${content_data}[SubmitQSR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${ENTITY_NAME} for ${QSR_ID} has been approved
    Set Test Variable    ${EXP_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval     ${APPROVER}    ${APPROVER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application

Transfer QSR to USER
    [Arguments]      ${content_data}    ${doc_no}    ${user_name}    ${password}
    [Documentation]    Tranfer Qsr Task to another user
    IF    '${content_data}[Transfer_QSR]'=='rbtnTransferYes'
        Login To VLMS    ${APPROVER}    ${APPROVER_PASSWORD}
        Navigate To Approve QSR    ${content_data}    ${QSR_ID}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Accept Document And Accept The Popup    ${content_data}[Approve_QSRAcceptMessage]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Navigate To Page Title Tab    ${content_data}[AssignDeliverables_Tab]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value For Radio Button    Transfer    ${content_data}[Transfer_QSR]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Value From Dropdown    ddlTransferto    ${TRANSFER_USER}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Enter Comments with Contains ID    Comments    Route to Approval
        Click Button In VLMS with Contains ID  SubmitFour
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    Task has been Transferred
        Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Logout From VLMS Application
    END

Reject Transfer Task
    [Arguments]    ${author_document_data}    ${username}    ${password}    ${approved_data}=None
    [Documentation]    This keyword used to Reject the Transfer Task
    Select Value For Radio Button    Tranfer    ${author_document_data}[Accept_TransferedTask?]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Comments with Contains ID    Comments    Route to Approval
    Click Button In VLMS with Contains ID  SubmitFour
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ENTITY_NAME} Qualification Service Request ${QSR_ID} Approve Transferred task has been rejected 
    Verify Document Notification Popup    ${EXPECTED_SUCCESS_MSG}     ${author_document_data}[Confirmation_Ok]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Logout From VLMS Application
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Logout From VLMS Application

Enter Comments with Contains ID
     [Documentation]    This keyword used to Enter Comments with Contains ID
    [Arguments]    ${comments_id}    ${input_comments}
    ${New.comments.ID}    Update Dynamic Value    ${textbox.QSR.Assign.deliverables.comments}    ${comments_id}
    Wait Until Element Is Visible    ${New.comments.ID}    ${MEDIUM_WAIT}
    input text    ${New.comments.ID}    ${input_comments}

Qualification Service Request with Review,Tranfer,Reject Route Back To Creator and Approval
    [Documentation]   This keyword used to Review,Tranfer,Reject Route Back To Creator and Approval
    [Arguments]    ${QSR_data}    ${QSR_ID}   ${Username}    ${User_Password}
    Qualification Service Request Route To Review    ${QSR_data}
    Qualification Service Request Route Back to Creator And Reviewed    ${QSR_data}    ${QSR_ID}   ${Username}    ${User_Password}
    Qualification Service Request Route For Approval     ${QSR_data}    ${QSR_ID}   ${Username}    ${User_Password}
    Qualification Service Request Tranfer The Task Reject And Approve    ${QSR_data}    ${QSR_ID}   ${Username}    ${User_Password}

Qualification Service Request Edit
    [Documentation]    This keyword used to Edit the Qualification Service Request    
    [Arguments]    ${QSR_data}
    Navigate To Module Tab    Content    Edit    Qualification Service Request    Edit Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.Re-initiate.framework.header}    ${MEDIUM_WAIT}
    IF    'QSR_EditName' in ${QSR_data}    Input Text    ${textbox.content.QSR.name}    ${QSR_data}[QSR_EditName]
    ${QSR_EditedName}    Set Variable    ${QSR_data}[QSR_EditName]
    Set Test Variable    ${QSR_EditedName}
    IF    'Edit_button' in ${QSR_data}    Select Value For Radio Button    Edit    ${QSR_data}[Edit_button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${QSR_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.Assign_deliverables.Submit}    ${MEDIUM_WAIT}
    IF    'Edit_button' in ${QSR_data}    Enter Comments with Contains ID    Comments    QSR_Edited
    Click Button In VLMS with Contains ID   ${QSR_data}[SubmitQSR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${QSR_EditedName} for ${QSR_ID} has been edited
    Set Test Variable    ${EXP_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval     ${USER}    ${USER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Deactivate
     [Documentation]    This keyword used to Dectivate the Qualification Service Request 
    [Arguments]    ${QSR_data}
    Navigate To Module Tab    Content    Edit    Qualification Service Request    Edit Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_EditedName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.Re-initiate.framework.header}    ${MEDIUM_WAIT}
    IF    'QSR_EditName' in ${QSR_data}    Input Text    ${textbox.content.QSR.name}    ${QSR_data}[QSR_EditName]
    ${QSR_EditedName}    Set Variable    ${QSR_data}[QSR_EditName]
    Set Test Variable    ${QSR_EditedName}
    IF    'Deactivate_button' in ${QSR_data}    Select Value For Radio Button    Deactivate    ${QSR_data}[Deactivate_button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${QSR_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.Assign_deliverables.Submit}    ${MEDIUM_WAIT}
    IF    'Deactivate_button' in ${QSR_data}    Enter Comments with Contains ID    Comments    QSR Deactivated
    Click Button In VLMS with Contains ID   ${QSR_data}[SubmitQSR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${QSR_EditedName} for ${QSR_ID} has been deactivated
    Set Test Variable    ${EXP_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval     ${USER}    ${USER_PASSWORD}    ${EXP_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Re-initiate
     [Documentation]    This keyword used to Re-initiate the Qualification Service Request 
    [Arguments]    ${QSR_data}
    Navigate To Module Tab    Content    Edit    Qualification Service Request    Edit Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_EditedName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.Re-initiate.framework.header}    ${MEDIUM_WAIT}
    Navigate To Page Title Tab    ${QSR_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Deactivate_button' in ${QSR_data}    Enter Comments with Contains ID    Comments    QSR activate
    Click Button In VLMS    Activate
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${QSR_EditedName} for ${QSR_ID} has been activated
    Set Test Variable    ${EXP_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval     ${USER}    ${USER_PASSWORD}    ${EXP_SUCCESS_MSG}   
    Wait Until Progressbar With IFrame    ${LONG_WAIT}     

Qualification Service Request Terminate
    [Documentation]     [Documentation]    This keyword used to Terminate the Qualification Service Request 
    [Arguments]    ${QSR_data}
    Navigate To Module Tab    Content    Edit    Qualification Service Request    Edit Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${QSR_EditedName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    2
    Wait Until Element Is Visible    ${label.Re-initiate.framework.header}    ${MEDIUM_WAIT}
    IF    'QSR_EditName' in ${QSR_data}    Input Text    ${textbox.content.QSR.name}    ${QSR_data}[QSR_EditName]
    ${QSR_EditedName}    Set Variable    ${QSR_data}[QSR_EditName]
    Set Test Variable    ${QSR_EditedName}
    IF    'Terminate_button' in ${QSR_data}    Select Value For Radio Button    Deactivate    ${QSR_data}[Terminate_button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${QSR_data}[AssignDeliverables_Tab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.Assign_deliverables.Submit}    ${MEDIUM_WAIT}
    IF    'Terminate_button' in ${QSR_data}    Enter Comments with Contains ID    Comments    QSR Terminated
    Click Button In VLMS with Contains ID   ${QSR_data}[SubmitQSR]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXP_SUCCESS_MSG}    Set Variable    Qualification Service Request ${QSR_EditedName} for ${QSR_ID} has been terminated
    Set Test Variable    ${EXP_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval     ${USER}    ${USER_PASSWORD}    ${EXP_SUCCESS_MSG}     
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate The Assigned Deliverable From Qualification Service Request
    [Documentation]    This keyword used to Terminate The Assigned Deliverable From Qualification Service Request Grid
    [Arguments]    ${QSR_data}
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task to Assign
    Enter Text In Mandatory Fields    Search    ${QSR_ID}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${checkbox.content.assign.deliverable.selection}    ${MEDIUM_WAIT}
    Select Checkbox    ${checkbox.content.assign.deliverable.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    Wait Until Element Is Visible      ${label.Remove.content.assign.deliverable.selection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.Remove.content.assign.deliverable.selection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${textarea.assign.deliverable.termination}    ${MEDIUM_WAIT}
    Input Text    ${textarea.assign.deliverable.termination}    Terminate the Assigned Deliverable
    Wait Until Element Is Visible     ${button.terminate.assign.deliverable}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.terminate.assign.deliverable}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${QSR_data}[Terminate_Successfully]    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Qualification Service Request Create,Edit,Deactivate And Terminate
    [Documentation]    This Keyword used Create,Edit,Deactivate And Terminate Qualification Service Request
    [Arguments]    ${QSR_data}    ${user_name}    ${password}
    Navigate To Create Qualification Service Request
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details in Editing Qualification Service Request    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Terminate The Assigned Deliverable From Qualification Service Request    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Edit    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Deactivate    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Re-initiate    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Qualification Service Request Terminate    ${QSR_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Generating A Print Labels For Completed Qualification Service Request
    [Documentation]    This Keyword used to Generating A Print Labels For Completed Qualification Service Request
    [Arguments]    ${QSR_data}
    Login To VLMS    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    System    Create    Print Label    Print Label
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.Qualification.Service.Request.Details.Filter}    ${MEDIUM_WAIT}
    Select Value From Dropdown    ddlCategory    ${QSR_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlSubCategory    ${QSR_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlEntityType    ${QSR_data}[QSR_EntityType]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible   ${dropdown.Print.label.Qsr.Entity}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${dropdown.Print.label.Qsr.Entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible   ${dropdown.Qsr.Entity.search_field}    ${MEDIUM_WAIT}
    Input Text    ${dropdown.Qsr.Entity.search_field}    ${QSR_Entity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    ${Entity_Firstvlue}    Update Dynamic Value    ${checkbox.Qsr.Entity.first_value}    ${QSR_Entity}
    Wait Until Element Is Visible    ${Entity_Firstvlue}    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${checkbox.Qsr.Entity.slection}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${checkbox.Qsr.Entity.slection}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.Qsr.Entity.search.Save}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.Qsr.Entity.search.Save}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.Qualification.Service.Request.Details.Filter}    ${MEDIUM_WAIT}   
    Click Element In VLMS    ${icon.Qualification.Service.Request.Details.Filter}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    2
    Enter Text In Mandatory Fields    QSRName    ${QSR_Name}
    Enter Text In Mandatory Fields    QSRNumber    ${QSR_ID}
    Click Button In VLMS    Search
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${updated_Qsr_ID}    Update Dynamic Value    ${label.Qualification.Service.Request.ID}    ${QSR_ID}
    Wait Until Element Is Visible    ${updated_Qsr_ID}    ${MEDIUM_WAIT}
    Verify String Should Be Equal    ${updated_Qsr_ID}    ${QSR_ID}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${checkbox.QSR.completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Print Barcode Label
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    wait until time    20
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.execution.non.executed.deatails}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.non.executed.deatails}
    Wait Until Element Is Visible    //div[@class="dxrd-report-preview-content"]    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    wait until time    2
    Unselect Frame
    Wait Until Element Is Visible    ${button.upload.attchment.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.upload.attchment.close}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Button In VLMS    Print Binder Back Label
    wait until time    20
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.execution.non.executed.deatails}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.execution.non.executed.deatails}
    Wait Until Element Is Visible    //div[@class="dxrd-report-preview-content"]    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    wait until time    2
    Unselect Frame
    Wait Until Element Is Visible    ${button.upload.attchment.close}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.upload.attchment.close}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    # wait until time    2
    # IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Document Status In Inventory
    [Arguments]    ${doc_id}    ${expected}
    [Documentation]    It is used to Verify document status
    Click Button In VLMS    ${doc_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${iframe.home.inventory_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Wait Until Element Is Visible    ${label.home.inventory.entity.approved_status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Get Text    ${label.home.inventory.entity.approved_status}
    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame
    Select Frame    ${iframe.framecontent}

Author External Document Trigerred Through Fuctional CCR Additional Deliverable Route To Review
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    [Documentation]    This keyword is used to enter details in author external document and submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Get Entity ID
    Wait Until Element Is Visible    ${label.external.document.entity}    ${MEDIUM_WAIT}
    ${ENTITY_ID}    Get Text    ${label.external.document.entity}
    Set Suite Variable    ${ENTITY_ID}
    Wait Until Element Is Visible    ${label.external.Authoring.Document.No}    ${MEDIUM_WAIT}
    ${ADD_DELIVERABLE_FRS_DOC_NO}    Get Text    ${label.external.Authoring.Document.No}
    Set Suite Variable    ${ADD_DELIVERABLE_FRS_DOC_NO}
    IF    'TargetDateType' in ${content_author_data}
        Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
        Select Target Date    ${content_author_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${content_author_data}[Year]    ${content_author_data}[Month]    ${content_author_data}[Date]
    END
    IF    'CCRNo.' in ${content_author_data}    Enter Text In Mandatory Fields    ChreqNo    ${content_author_data}[CCRNo.]
    IF    'DocumentMetadataForm' in ${content_author_data}    Select Value From Dropdown    ddlDocMeta    ${content_author_data}[DocumentMetadataForm]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'FileName' in ${content_author_data}    Upload External Document And Verify Success Message    ${content_author_data}[FileName]
    IF    'OriginalAuthor' in ${content_author_data}    Select Original Author    ${content_author_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'SaveDraft' in ${content_author_data}
        Click Button In VLMS    Save Draft
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Saved External Document Success Message    ${content_author_data}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        RETURN
    END
    IF    'ConfirmRoute' in ${content_author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}    Select Value From Dropdown with Text    ddlUserType    ${content_author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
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
   ${Expected_Message}    Set Variable    Functional Requirement Specification Document ${ADD_DELIVERABLE_FRS_DOC_NO} for ${ENTITY_ID} has been routed for Review
   Verify Confirmation Popup    ${Expected_Message}    btnMessageOk
   Wait Until Progressbar With IFrame    ${LONG_WAIT}

Naviagte to Edit Document
    [Documentation]    This keyword is used to navigate to edit the document
    Navigate To Module Tab    Content    Edit    External Document    Select Document to Edit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Edit The WIP Document
    [Documentation]    This keyword is used to edit the wip document
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    Naviagte to Edit Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ADD_DELIVERABLE_FRS_DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Edit_Document' in ${content_author_data}    Select Value For Radio Button    rbtnTerminate    ${content_author_data}[Edit_Document]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${content_author_data}[Document_Edit_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Functional Requirement Specification document authoring task ${ADD_DELIVERABLE_FRS_DOC_NO} for ${ENTITY_ID} has been edited    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Terminate The WIP Document
    [Documentation]    This keyword is used to edit the wip document
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    Naviagte to Edit Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ADD_DELIVERABLE_FRS_DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Terminate_Document' in ${content_author_data}    Select Value For Radio Button    rbtnTerminate    ${content_author_data}[Terminate_Document]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    Enter Text In Mandatory Fields    Comments    ${content_author_data}[Document_Terminate_Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    Functional Requirement Specification document authoring task ${ADD_DELIVERABLE_FRS_DOC_NO} for ${ENTITY_ID} has been terminated    btnMessageOk        
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

WIP Document Edit And Termiante
    [Documentation]    This keyword is used to edit the wip document and terminate
    [Arguments]    ${content_author_data}    ${login_user}    ${login_password}
    # Edit The WIP Document    ${content_author_data}    ${login_user}    ${login_password}
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Terminate The WIP Document    ${content_author_data}    ${login_user}    ${login_password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Entity And Expand Tree View    ${content_author_data}[TreeView]    ${content_author_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Verify Document Details And Status In Inventory    ${ADD_DELIVERABLE_FRS_DOC_NO}    ${content_author_data}[Document_Status]

Review The Routed Document
    [Arguments]    ${peer_review_data}
    [Documentation]    It is used to Peer Review/Review The Document
    Navigate To Module Tab    Content    Review    Document    Review Document    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section     ${ADD_DELIVERABLE_FRS_DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Accept Document And Accept The Popup    ${peer_review_data}[AcceptMsg]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab     ${peer_review_data}[PageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${peer_review_data}    Select Value For Radio Button    ConfirmReview    ${peer_review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${peer_review_data}    Select Value For Radio Button    rbtntransfer    ${peer_review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.assign_doc.default_content_type}
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    Wait Until Element Is Visible    ${label.assign_doc.default_entity_name}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    Wait Until Element Is Visible    ${label.assign_doc.default_entity_no}    ${MEDIUM_WAIT}    Entity no is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.assign_doc.default_exe_no}    ${SHORT_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='True'
        ${exe_no}    Get Text    ${label.assign_doc.default_exe_no}
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} Execution ${exe_no} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${peer_review_data}    Select Value From Dropdown    Transferto    ${peer_review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${peer_review_data}    Enter Text In Mandatory Fields    Comments    ${peer_review_data}[Comments]
    IF    'Button' in ${peer_review_data}    Select Submit/Reset Button    ${peer_review_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${peer_review_data} and '${status}'=='False'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${ADD_DELIVERABLE_FRS_DOC_NO} for ${entity_name} - ${entity_no} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
     IF    'CCVS' in ${peer_review_data} and '${status}'=='False'
        ${EXP_SUCCESS_MSG}    Set Variable    Change Control Validation Summary execution ${ccvs_no} for ${EXECUTION_TASK_ENTITY} has been Reviewed
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${EXP_SUCCESS_MSG}    btnMessageOk
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Route Document To Approval
    [Arguments]    ${message}    ${page_title}    ${author_data}
    [Documentation]    It is used to route The Document to approval
    Navigate To Module Tab    Content    Author    External Document    Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section     ${ADD_DELIVERABLE_FRS_DOC_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${message}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${page_title}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'DocumentTitle' in ${author_data}    Enter Text In Mandatory Fields    DocumentTitle    ${author_data}[DocumentTitle]
    IF    'Description' in ${author_data}    Enter Text In Mandatory Fields    Description    ${author_data}[Description]
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    'CheckIn' in ${author_data}    Select Value For Radio Button    ConfirmReview    ${author_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_data}    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    IF    'RouteFor' in ${author_data}    Select Value From Dropdown with Text    ddlUserType    ${author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${author_data}[RouteFor]' == 'Peer Review/Collaborative Authoring'
        Select Users For Peer Review    ${REVIEWER}    ${author_data}[Tenure]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TransferTask' in ${author_data}    Select Value For Radio Button    Review    ${author_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${author_data}    Select Value From Dropdown    Transferto    ${author_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Scroll To Element    ${button.universal.submit}
    IF    'TransferTenure' in ${author_data}    Enter Text In Mandatory Fields    TranferTenure    ${author_data}[TransferTenure]
    IF    'Comments' in ${author_data}    Enter Text In Mandatory Fields    Comments    ${author_data}[Comments]
    IF    'Button' in ${author_data}    Select Submit/Reset Button    ${author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
     ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'
        ${button_status}    Run Keyword And Return Status    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
        IF    '${button_status}'=='False'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnAuthoringOk
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${author_data}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${author_data}[ContentType] document ${doc_no} for ${entity_name} - ${entity_no} has been routed for ${author_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Expand Tree View In Maintain Deliverable
    [Arguments]    ${locator}    ${tree_view}    ${entity_name}
    [Documentation]    Is is used to expand the tree view in maintain deliverable
    @{splitted_tree_view}    Split String    ${tree_view}    ,
    ${tree_view_count}    Get Length    ${splitted_tree_view}
    FOR    ${key}    IN RANGE    0    ${tree_view_count}
        IF    '${splitted_tree_view}[${key}]'=='$'
            ${icon.inventory.tree_view.newplus}    Update Dynamic Values    ${icon.maintain.deliverable.tree.entity}    ${locator}    ${entity_name}
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
            Wait Until Time    2
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            wait until time    1
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        ELSE
            ${icon.inventory.tree_view.newplus}    Update Dynamic Values    ${icon.maintain.deliverable.tree}    ${locator}    ${splitted_tree_view}[${key}]
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${MEDIUM_WAIT}
            wait until time    2
            Scroll Element Into View    ${icon.inventory.tree_view.newplus}
            Wait Until Time    1  
            Wait Until Element Is Visible    ${icon.inventory.tree_view.newplus}    ${LONG_WAIT}    ${tree_view} plus is not visible after waiting for ${MEDIUM_WAIT} seconds
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.inventory.tree_view.newplus}
            IF    '${status}'=='False'    Javascript Click    ${icon.inventory.tree_view.newplus}
        END
    END

Navigate To Assign Document Authoring For New Entity
    [Arguments]    ${new_entity}
    [Documentation]    This keyword will navigate to initiate Assign Document Authoring page
    Navigate To Module Tab    Content    Assign    Document    Select Authoring Task
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Task From The Section    Initiated    Task ID    ${new_entity}    Initiated
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Verify Document Details And Status In Inventory
    [Arguments]    ${document_no}    ${expected}
    [Documentation]    It is used to Verify document status
    Click Button In VLMS    ${document_no}
    Wait Until Element Is Visible    ${iframe.home.inventory_details}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.home.inventory_details}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.inventory.document.status}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_status}    Run Keyword And Continue On Failure    Get Text    ${label.inventory.document.status}
    Run Keyword And Continue On Failure    Verify String Should Be Equal    ${actual_status}    ${expected}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Route Document For Peer Review/Approval In Trace Deliverable
    [Arguments]    ${message}    ${page_title}    ${author_data}
    [Documentation]    It is used to route document for peer review/approval
    Logout From VLMS Application
    Login To VLMS Application    ${BASE_URL}    ${USER}    ${USER_PASSWORD}
    Navigate To Module Tab    Content    Author    Document    Select Document to Author    True
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ccvs_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Accept Document And Accept The Popup    ${message}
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
    IF    'RouteFor' in ${author_data}    Select Value From Dropdown with Text    Route    ${author_data}[RouteFor]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${author_data}[RouteFor]' == 'Peer Review/Collaborative Authoring'
        Select Users For Peer Review    ${REVIEWER}    ${author_data}[Tenure]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'TransferTask' in ${author_data}    Select Value For Radio Button    Review    ${author_data}[TransferTask]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${author_data}    Select Value From Dropdown    Transferto    ${author_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTenure' in ${author_data}    Enter Text In Mandatory Fields    TranferTenure    ${author_data}[TransferTenure]
    IF    'Comments' in ${author_data}    Enter Text In Mandatory Fields    Comments    ${author_data}[Comments]
    Wait Until Element Is Visible    ${button.verify_mapping}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${button.verify_mapping}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${Element_Status}    Run Keyword And Return Status    Page Should Contain Element    //input[id="val1_btnerrorok"]    ${MEDIUM_WAIT}
    IF    '${Element_Status}'=='True'
        Click Element In VLMS    //input[id="val1_btnerrorok"]
        Unselect Frame
    ELSE
        Unselect Frame
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
        IF    '${status}'=='True'
            Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}
            Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
        END        
    END
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.electronic_sign.user}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Handle Electronic Sign    ${USER}    ${USER_PASSWORD}    Submit
        Verify Notification Popup    Auto mapping has been initiated    btnMessageOk
    END
    wait until time    2
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    wait until time    2
    select frame    ${iframe.framecontent}
    # ${mapping_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.auto.mapping.message.confirmation.ok}    ${MEDIUM_WAIT}
    # IF    '${mapping_status}'=='True'    Verify Notification Popup    Auto mapping has been initiated    btnMessageOk
    ${status}    Run Keyword And Return Status    Page Should Contain Element    ${label.content.auto.mapping.has.been.initiated}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Auto mapping has been initiated    btnMessageOk
    Wait Until Element Is Visible    ${button.universal.submit}    ${MEDIUM_WAIT}
    IF    'Wait' in ${author_data}    wait until time    ${author_data}[Wait]
    IF    'Button' in ${author_data}    Select Submit/Reset Button    ${author_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to proceed?    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Document mapping not verified. Do you want to proceed?    btnDevelopmentAlertOk
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    Do you want to continue without generating CCVS?    ${SHORT_WAIT}
    IF    '${status}'=='True'    Verify Notification Popup    Do you want to continue without generating CCVS?    btnAuthoringOk
    IF    'RouteFor' in ${author_data}
        ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been routed for ${author_data}[RouteFor]
        Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    END

Approve Document
    [Arguments]    ${author_document_data}    ${username}    ${password}    ${approved_data}=None
    [Documentation]    Approve the document
    IF    '${author_document_data}[AddAttachment]' == 'Approve'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select The Section    Additional Information
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Add Attachments
        Verify Success Message For Attachments
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ConfirmRoute' in ${author_document_data}    Select Value For Radio Button    Approves?    ${author_document_data}[ConfirmRoute]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${author_document_data}    Enter Comments/Description    txtComments    ${author_document_data}[Comments]
    ${content_type}    Get Text    ${label.assign_doc.default_content_type}
    ${doc_no}    Get Text    ${label.assign_doc.default_doc_no}
    IF    '${approved_data}'=='GetDetails'
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Doc No    ${doc_no}
        ${doc_title}    Get Text    ${label.content.document.doc_title}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Document Title    ${doc_title}
        ${description}    Get Text    ${label.content.document.description}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Description    ${description}
    END
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    IF    'Button' in ${author_document_data}    Select Submit/Reset Button    ${author_document_data}[Button]
    ${logged_user}    ${date_time}    Handle Electronic Sign    ${username}    ${password}    ${author_document_data}[Button]
    IF    '${approved_data}'=='GetDetails'
        ${time_zone}    Get Timezone
        Select Frame    ${iframe.framecontent}
        ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved By    ${logged_user}
        Set To Dictionary    ${APPROVED_DOC_DETAILS}    Approved On    ${date_time_zone}
    END
    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    IF    '${author_document_data}[ConfirmRoute]'=='rdoApprovalYes'
        ${EXP_SUCCESS_MSG}    Set Variable    ${content_type} document ${doc_no} for ${entity_name} - ${entity_no} has been Approved
        Verify String Should Be Equal    ${actual_msg}    ${EXP_SUCCESS_MSG}
        Set Test Variable    ${EXP_SUCCESS_MSG}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot    

Create WIP Template For Recover File System
    [Arguments]    ${create_data}    ${username}    ${password}    ${PR_user_name}    ${PR_password}    ${approved_data}=None
    [Documentation]    Approve the document
    Navigate To Create Template
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    #IF    'TaskType' in ${create_data}    Select Value For Radio Button    rbtNew    ${create_data}[TaskType]
    IF    'Template For' in ${create_data}    Select Value From Dropdown    ddlTempType    ${create_data}[Template For]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${tempfor}    Set Variable    ${create_data}[Template For]
    IF    '${tempfor}'=='Document'    Select Value From Dropdown    ddlTemplateType    ${create_data}[Template Type]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Template Group' in ${create_data}    Select Value From Dropdown    ddlTemplateGroup    ${create_data}[Template Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplateName' in ${create_data}
        ${TemplateName}    Get Unique Test Data    ${create_data}[TemplateName]
        Enter Text In Mandatory Fields    BoxName    ${TemplateName}
    END
    ${TEMPLATE_NAME}    Set Variable    ${TemplateName}
    Set Suite Variable    ${TEMPLATE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplatePrefix' in ${create_data}    Enter Text In Mandatory Fields    Prefix    ${create_data}[TemplatePrefix]
    ${TEMPLATE_PREFIX}    Set Variable    ${create_data}[TemplatePrefix]
    Set Suite Variable    ${TEMPLATE_PREFIX}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TemplateDescription' in ${create_data}
        Wait Until Element Is Visible    ${iframe.content.template.description}    ${LONG_WAIT}
        Select Frame    ${iframe.content.template.description}
        Javascript Click    ${body.template.description}
        Press Keys    ${body.template.description}    ${create_data}[TemplateDescription]
        Switch To Parent Frame
    END
    IF    '${create_data}[Template For]'=='Validation Plan' or '${create_data}[Template For]'=='Validation Summary'
        ${split_Section}    Split String    ${create_data}[Section]    |
        ${count}    Get Length    ${split_Section}
        FOR    ${key}    IN RANGE    0    ${count}
            ${checkbox.create.tempate.section.validtion.updated}    Update Dynamic Value    ${checkbox.create.tempate.section.validtion}    ${split_Section}[${key}]
            Javascript Click    ${checkbox.create.tempate.section.validtion.updated}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Upload External Document And Verify Success Message    ${create_data}[FileName]
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${create_data}[ApprovalRequired]' == 'rdoYes'
        IF    'ApprovalRequired' in ${create_data}    Select Value For Radio Button    check    ${create_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'TargetDateType' in ${create_data}
            Click Calendar Icon In Vlms    ${icon.content.assign_doc.calendar}
            Select Target Date    ${create_data}[TargetDateType]    txtBoxTargetDate    txtBoxTargetDate_DrpPnl_Calendar1_506    txtBoxTargetDate_DrpPnl_Calendar1_504    ${create_data}[Year]    ${create_data}[Month]    ${create_data}[Date]
        END
        IF    'WorkFlow' in ${create_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${create_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${create_data}[PeerReview]' == 'Yes'
            IF    'PeerReview' in ${create_data}    Select Value From Dropdown    ddlUserType    Peer Review
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${create_data}[Tenure]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
            ${template_id}    Get Text    ${tab.template.id}
            Set Suite Variable    ${template_id}
            IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            ${logged_user}    ${date_time}    Handle Electronic Sign    ${user_name}    ${password}     Submit
            ${time_zone}    Get Timezone
            Select Frame    ${iframe.framecontent}
            ${APPROVED_DOC_DETAILS}    Create Dictionary
            Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed By    ${logged_user}
            ${date_time_zone}    Set Variable    ${date_time} (${time_zone})
            Set To Dictionary    ${APPROVED_DOC_DETAILS}    Authoring Completed On    ${date_time_zone}
            Set Suite Variable    ${APPROVED_DOC_DETAILS}
            Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for PeerReview    ${create_data}[ButtonOption]
            Peer Review Template    ${template_id}    ${create_data}    ${PR_user_name}    ${PR_password}    ${user_name}    ${password}
            Logout From VLMS Application
            Login To VLMS    ${user_name}    ${password}
            Navigate To Reviewed Template    ${template_id}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Navigate To Page Title Tab    Peer Reviewed Template Task
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'RouteFor' in ${create_data}    Select Value From Dropdown with Text    ddlUserType    ${create_data}[RouteFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
            ${TEMPLATE_ID}    Get Text    ${tab.template.id}
            Set Suite Variable    ${TEMPLATE_ID}
            IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Handle Electronic Sign    ${user_name}    ${password}     Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for ${create_data}[RouteFor]    ${create_data}[ButtonOption]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ELSE
            IF    'RouteFor' in ${create_data}    Select Value From Dropdown with Text    ddlUserType    ${create_data}[RouteFor]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            IF    'Comments' in ${create_data}    Enter Comments/Description    txtComments    ${create_data}[Comments]
            ${TEMPLATE_ID}    Get Text    ${tab.template.id}
            Set Suite Variable    ${TEMPLATE_ID}
            IF    'Button' in ${create_data}    Select Submit/Reset Button    ${create_data}[Button]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Handle Electronic Sign    ${user_name}    ${password}     Submit
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Verify Confirmation Popup    Document Template ${create_data}[TemplateName]-${template_id} has been routed for ${create_data}[RouteFor]    ${create_data}[ButtonOption]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
        Review WIP Template For Recovery    ${template_id}    ${create_data}    ${PR_user_name}    ${PR_password}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Review WIP Template For Recovery
    [Arguments]    ${template_id}    ${review_data}    ${Rev_user_name}    ${Rev_password}
    [Documentation]    It is used to complete the review of Template
    Navigate To Review Template    ${TemplateName}
    Accept Document And Accept The Popup    Review Template has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    ${review_data}[ReviewPageTab]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'CheckIn' in ${review_data}    Select Value For Radio Button    ConfirmReview    ${review_data}[CheckIn]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Transfer' in ${review_data}    Select Value For Radio Button    rbtntransfer    ${review_data}[Transfer]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'TransferTo' in ${review_data}    Select Value From Dropdown    Transferto    ${review_data}[TransferTo]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Reviewed' in ${review_data}    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${review_data}    Enter Text In Mandatory Fields    Comments    ${review_data}[Comments]
    IF    'Button' in ${review_data}    Select Submit/Reset Button    ${review_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${Rev_user_name}    ${Rev_password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${review_data}[TemplateName]-${template_id} Template has been Reviewed    ${review_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create WIP Content Library For Recover File System
    [Arguments]    ${contentLibrary_data}    ${username}    ${password}
    [Documentation]    Create WIP Content Library
    Navigate To Initiate Content Library Page
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Initiate Content Library    ${contentLibrary_data}    ${username}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Verify Confirmation Popup    ${contentLibrary_data}[ExpectedMessage]    ${contentLibrary_data}[ButtonOption]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Author Content Library Page    ${contentLibrary_data}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Author WIP Content Library For Recovery    ${contentLibrary_data}    ${username}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Author WIP Content Library For Recovery
    [Arguments]    ${content_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Content Library
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        Wait Until Element Is Visible    ${label.content.author.content_library.select.content_lib_task.author}    ${LONG_WAIT}    Author Content Library screen is not visible after waiting ${LONG_WAIT} seconds
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create}    ${MEDIUM_WAIT}    Create Link is not visible after waiting ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${link.content.author.content_library.select_task.create}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${link.content.author.content_library.select_task.create.select_req}    ${MEDIUM_WAIT}    Select Link is not visible after waiting ${MEDIUM_WAIT} seconds
    END
    IF    'SelectRequirements' in ${content_data}
        Click Element In VLMS    ${link.content.author.content_library.select_task.create.select_req}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Requirements    ${content_data}[SelectRequirements]
    END
    Wait Until Element Is Visible    ${label.contentlibraryNo.content.author.contentlibrary}    ${MEDIUM_WAIT}
    ${CONTENT_LIBRARY_NO}    Get Text    ${label.contentlibraryNo.content.author.contentlibrary}
    Set Test Variable    ${CONTENT_LIBRARY_NO}
    IF    '${content_data}[ContentLibraryType]'=='rbtEntity'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    TestFnTitle    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Prefix' in ${content_data}    Enter Text In Mandatory Fields    TestFnPrefix    ${content_data}[Prefix]
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        IF    'ContentLibraryName' in ${content_data}    Enter Text In Mandatory Fields    BoxName    ${content_data}[ContentLibraryName]
        ${ContentLibraryName}    Set Variable    ${content_data}[ContentLibraryName]
        Set Suite Variable    ${ContentLibraryName}
        IF    'Description' in ${content_data}    Enter Comments/Description    txtBoxDesc   ${content_data}[Description]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'
        Upload External Document And Verify Success Message    ${content_data}[FileName]
    END
    IF    'ContentLibraryStructure' in ${content_data}    Select Value From Dropdown    ddlTable    ${content_data}[ContentLibraryStructure]
    IF    'RowDetails1' in ${content_data}
        Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add a row icon is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Select Requirements From Content Table And Verify Displayed Details    ${content_data}[RowNo1]    ${content_data}[ContentTableRequirements]
        Enter Details In Content Library Table    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
        Verify Entered Details In The Content Library Grid    ${content_data}[RowNo1]    ${content_data}[RowDetails1]
    END
    IF    '${content_data}[ContentLibraryType]'=='rbtGeneric'    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${content_data}[ApprovalRequired]'=='rdoYes'
        IF    'ApprovalRequired' in ${content_data}    Select Value For Radio Button    check    ${content_data}[ApprovalRequired]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'WorkFlow' in ${content_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_data}[WorkFlow]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    'RouteFor' in ${content_data}    Select Value From Dropdown with Text    ddlUserType    Review
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Comments' in ${content_data}    Enter Comments/Description    txtComments    ${content_data}[Comments]
    IF    'Button' in ${content_data}    Select Submit/Reset Button    ${content_data}[Button]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    Content Library ${content_data}[ContentLibraryName]--${CONTENT_LIBRARY_NO} has been routed for Review
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Module Tab    Content    Review    Content Library    Review Content library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${ContentLibraryName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.vg_logo}
    Wait Till Loading Icon Is Invisible    ${web.img.vlms.loading_document}
    Click Accept Button And Accept The Popup    Review Content Library has been accepted
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Review Content library
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.assign.authoring.peer_review_completed}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${REVIEWER}    ${REVIEWER_PASSWORD}    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${ContentLibraryName}-${CONTENT_LIBRARY_NO} Content Library has been Reviewed
    Set Test Variable    ${EXPECTED_SUCCESS_MSG}
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Create WIP Document For Recover File System
    [Arguments]    ${content_author_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to Author Content Library
    Navigate To Create External Document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Details And Submit In Upload Document Authored Externally    ${content_author_data}    ${user_name}    ${password}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Search And Select The Value From The Section    ${WORD_DOCUMENT_NO}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab    Upload Document Authored Externally
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${content_type}    Get Variable Value    ${content_author_data}[ContentType]
    ${entity_name}    Get Text    ${label.assign_doc.default_entity_name}
    ${entity_no}    Get Text    ${label.assign_doc.default_entity_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Checkbox    ${checkbox.content.author.doc.confirm_routing}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'ApprovalRequired' in ${content_author_data}    Select Value For Radio Button    check    ${content_author_data}[ApprovalRequired]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'WorkFlow' in ${content_author_data}    Select Value From Dropdown    select2-ddWorkFlow-container    ${content_author_data}[WorkFlow]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'RouteFor' in ${content_author_data}
        Select Value From Dropdown with Text    ddlUserType    ${content_author_data}[RouteFor]
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        IF    '${content_author_data}[RouteFor]'=='Peer Review'
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
            Select Users For Peer Review    ${REVIEWER}   ${content_author_data}[Tenure]
            Wait Until Progressbar With IFrame    ${LONG_WAIT}
        END
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    'Comments' in ${content_author_data}    Enter Comments/Description    txtComments    ${content_author_data}[Comments]
    Select Submit/Reset Button    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}     Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_SUCCESS_MSG}    Set Variable    ${content_type} document ${ENTITY_ID} for ${entity_name} - ${entity_no} has been routed for ${content_author_data}[RouteFor]
    Verify Document Is Routed For Peer Review/Review/Approval    ${user_name}    ${password}    ${EXPECTED_SUCCESS_MSG}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
