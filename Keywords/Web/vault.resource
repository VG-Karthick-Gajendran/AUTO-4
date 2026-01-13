*** Settings ***
Documentation     This Vault resource file has all the vault keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Enter Details To Create Package Group
    [Arguments]    ${pkgGroup_data}    ${user_name}    ${password}
    [Documentation]    This keyword is used to enter details in create package group
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In TextBox    txtboxTitle    ${pkgGroup_data}[PackageGroupName]
    IF    'Description' in ${pkgGroup_data}    Enter Text In TextBox    txtboxTitle    ${pkgGroup_data}[Description]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    ${pkgGroup_data}[PackageGroupName] Package Group has been created.
    Set Test Variable    ${EXPECTED_MESSAGE}
    Set Suite Variable    ${PACKAGE_GROUP}    ${pkgGroup_data}[PackageGroupName]

Select Document For Package Details
    [Arguments]    ${site}    ${tree_view}    ${entity_nme}    ${index}
    [Documentation]    Is is used to expand the tree view
    Expand Tree View for Document from Vault    ${site}    Aspxsplitter1_tvMenu    ${tree_view}    ${entity_nme}
    ${updated.checkbox.bind.document.fromvault.documentno}    Update Dynamic Value    ${checkbox.vault.package.documentno}    ${index}
    Wait Until Element Is Visible    ${updated.checkbox.bind.document.fromvault.documentno}    ${MEDIUM_WAIT}
    ${documnet_no}    Get Text    ${updated.checkbox.bind.document.fromvault.documentno}
    Set Suite Variable    ${documnet_no}
    Click Element In VLMS    ${updated.checkbox.bind.document.fromvault.documentno}

Enter Details To Create Package
    [Arguments]    ${pkgGroup_data}    ${user_name}    ${password}    ${PackageGroupName}
    [Documentation]    This keyword is used to enter details in create package
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${index}    Set Variable    1
    IF    'Document' in ${pkgGroup_data}
        Select Document For Package Details    Documents    ${pkgGroup_data}[Document]    ${pkgGroup_data}[Entity]    ${index}
        Click Button In VLMS    Save
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    'Templates' in ${pkgGroup_data}
        Select Document For Package Details    Templates    ${pkgGroup_data}[TemplateTreeView]    ${pkgGroup_data}[Templates]    ${index}
        Click Button In VLMS    Save
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Select Value From Dropdown    ddlPackageGroup    ${PackageGroupName}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In TextBox    Aspxsplitter1_txtboxTitle    ${pkgGroup_data}[PackageName]
    IF    'Description' in ${pkgGroup_data}    Enter Text In TextBox    Aspxsplitter1_txtboxDescription    ${pkgGroup_data}[Description]
    IF    'Scope' in ${pkgGroup_data}    Enter Text In TextBox    Aspxsplitter1_txtScope    ${pkgGroup_data}[Scope]
    IF    'Comments' in ${pkgGroup_data}    Enter Text In TextBox    Aspxsplitter1_txtComments    ${pkgGroup_data}[Comments]
    Click Button In VLMS    Submit
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Handle Electronic Sign    ${user_name}    ${password}    Submit
    ${EXPECTED_MESSAGE}    Set Variable    ${pkgGroup_data}[PackageName] Package has been created.
    Set Test Variable    ${EXPECTED_MESSAGE}

Naviagte To Vault Documents Tabs
    [Arguments]    ${upper_tab}    ${lower_tab}
    [Documentation]    This keyword is used to navigate to Vault Documents Tabs
    Navigate To Tab In Vault Documents    ${upper_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Tab In Vault Documents    ${lower_tab}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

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

Verify Approved Templates/ContentLibrary In Vault Manager
    [Arguments]    ${site}    ${vault_data}    ${docum_no}=none
    [Documentation]    This keyword to used to document selection in Vault Manager
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${iframe.vault.view.document.doc_details}    ${SHORT_WAIT}
    Select Frame    ${iframe.vault.view.document.doc_details}
    Expand Tree View for Document from Vault    ${site}    tvMenu    ${vault_data}[TreeView]    ${vault_data}[GroupName]
    IF    '${docum_no}' == 'none'
        Wait Until Element Is Visible     ${link.vault.view.document.firstvalue}    ${MEDIUM_WAIT}
        ${value}    Get Text    ${link.vault.view.document.firstvalue}
        ${value_list}    Split String    ${value}    -
        ${name}    Set Variable    ${value_list}[0]
        ${value_no}    Set Variable    ${value_list}[1]
        ${value_id}    Remove String    ${value_no}    [    ]
        Click Element In VLMS    ${link.vault.view.document.firstvalue}
    ELSE
        ${Icon.Vault.Document.selection.new}    Update Dynamic Value    ${Icon.Vault.Document.selection}    ${docum_no}
        Wait Until Element Is Visible    ${Icon.Vault.Document.selection.new}    ${LONG_WAIT}    Document is not visible ${LONG_WAIT} in seconds
        Scroll Till Element Is Visible    ${Icon.Vault.Document.selection.new}
        Click Element In VLMS    ${Icon.Vault.Document.selection.new}
    END
    Wait Until Element Is Visible    ${iframe.Vault.documents.Approve.Doc.Deatils}    ${MEDIUM_WAIT} 
    Select Frame    ${iframe.Vault.documents.Approve.Doc.Deatils}
    Wait Until Element Is Visible    ${label.vault.approved.template.id}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${templateid}    Get Text    ${label.vault.approved.template.id}
    Verify String Should Be Equal    ${templateid}    ${value_id}
    Wait Until Element Is Visible    ${label.vault.approved.template.title}    ${MEDIUM_WAIT}    Status is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${templatetitle}    Get Text    ${label.vault.approved.template.title}
    Verify String Should Be Equal    ${templatetitle}    ${name}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Unselect Frame

Recover WIP Document From Vault
    [Arguments]    ${recovery_data}    ${docum_no}=none
    [Documentation]    This keyword to used to recover wip document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.button.vault.documnet.recovery.type}    Update Dynamic Value    ${button.vault.documnet.recovery.type}    Authoring
    Click Element In VLMS    ${update.button.vault.documnet.recovery.type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlsiteselect    ${SITE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlCategory    ${recovery_data}[Category]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlSubCategory    ${recovery_data}[SubCategory]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Dropdown Value With Partial Text    ddlEntity    ${recovery_data}[Entity]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${docum_no}' == 'none'
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        ${docum_no}    Get Text    ${link.vault.recovery.authoring.document.firstvalue}
        Click Element In VLMS    ${link.vault.recovery.authoring.document.firstvalue}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        Search And Select The Value From The Section    ${docum_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${label.vault.recovery.document.grid}    ${MEDIUM_WAIT}
    ${updated.button.vault.recovery.document.version}    Update Dynamic Value    ${button.vault.recovery.document.version}    ${recovery_data}[Version]
    Click Element In VLMS    ${updated.button.vault.recovery.document.version}
    Click Button In VLMS    Recover
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    File system recovered successfully
    Set Test Variable    ${EXPECTED_MESSAGE}

Recover Template Document From Vault
    [Arguments]    ${recovery_data}    ${docum_no}=none
    [Documentation]    This keyword to used to recover template document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.button.vault.documnet.recovery.type}    Update Dynamic Value    ${button.vault.documnet.recovery.type}    Templates
    Click Element In VLMS    ${update.button.vault.documnet.recovery.type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlsiteselect    ${SITE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTemplateGroup    ${recovery_data}[Template_Group]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${docum_no}' == 'none'
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        ${docum_no}    Get Text    ${link.vault.recovery.authoring.document.firstvalue}
        Click Element In VLMS    ${link.vault.recovery.authoring.document.firstvalue}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        Search And Select The Value From The Section    ${docum_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${label.vault.recovery.document.grid}    ${MEDIUM_WAIT}
    ${updated.button.vault.recovery.document.version}    Update Dynamic Value    ${button.vault.recovery.document.version}    ${recovery_data}[Version]
    Click Element In VLMS    ${updated.button.vault.recovery.document.version}
    Click Button In VLMS    Recover
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    File system recovered successfully
    Set Test Variable    ${EXPECTED_MESSAGE}

Recover WIP Content Libraray Document From Vault
    [Arguments]    ${recovery_data}    ${docum_no}=none
    [Documentation]    This keyword to used to recover content library document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${update.button.vault.documnet.recovery.type}    Update Dynamic Value    ${button.vault.documnet.recovery.type}    Content Library
    Click Element In VLMS    ${update.button.vault.documnet.recovery.type}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlsiteselect    ${SITE_NAME}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Select Value From Dropdown    ddlTemplateGroup    ${recovery_data}[ContentLibraryGroup]
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${docum_no}' == 'none'
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        ${docum_no}    Get Text    ${link.vault.recovery.authoring.document.firstvalue}
        Click Element In VLMS    ${link.vault.recovery.authoring.document.firstvalue}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE
        Wait Until Element Is Visible     ${link.vault.recovery.authoring.document.firstvalue}    ${MEDIUM_WAIT}
        Search And Select The Value From The Section    ${docum_no}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    Wait Until Element Is Visible    ${label.vault.recovery.document.grid}    ${MEDIUM_WAIT}
    ${updated.button.vault.recovery.document.version}    Update Dynamic Value    ${button.vault.recovery.document.version}    ${recovery_data}[Version]
    Click Element In VLMS    ${updated.button.vault.recovery.document.version}
    Click Button In VLMS    Recover
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${EXPECTED_MESSAGE}    Set Variable    File system recovered successfully
    Set Test Variable    ${EXPECTED_MESSAGE}

Verify System Allows To View Reference For Entity
    [Arguments]    ${reference}    ${vault_data}    ${site}    ${docum_no}=none
    [Documentation]    This keyword to used to recover content library document
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible     ${iframe.vault.view.document.doc_details}    ${SHORT_WAIT}
    Select Frame    ${iframe.vault.view.document.doc_details}
    Expand Tree View for Document from Vault    ${site}    tvMenu    ${vault_data}[TreeView]
    IF    '${docum_no}' == 'none'
        Wait Until Element Is Visible     ${link.vault.view.document.firstvalue}    ${MEDIUM_WAIT}
        ${value}    Get Text    ${link.vault.view.document.firstvalue}
        ${value_list}    Split String    ${value}    -
        ${name}    Set Variable    ${value_list}[0]
        ${value_no}    Set Variable    ${value_list}[1]
        ${value_id}    Remove String    ${value_no}    [    ]
        Click Element In VLMS    ${link.vault.view.document.firstvalue}
        Wait Until Time    2
    ELSE
        ${Icon.Vault.Document.selection.new}    Update Dynamic Value    ${Icon.Vault.Document.selection}    ${docum_no}
        Wait Until Element Is Visible    ${Icon.Vault.Document.selection.new}    ${LONG_WAIT}    Document is not visible ${LONG_WAIT} in seconds
        Scroll Till Element Is Visible    ${Icon.Vault.Document.selection.new}
        Click Element In VLMS    ${Icon.Vault.Document.selection.new}
        Wait Until Time    2
    END
    Wait Until Element Is Visible    ${iframe.Vault.documents.Approve.Doc.Deatils}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.Vault.documents.Approve.Doc.Deatils}
    Wait Until Element Is Visible    ${label.vault.reference.entity.attchmentfil.table}    ${MEDIUM_WAIT}
    ${updated.label.vault.reference.entity.attachmentfile.reference}    Update Dynamic Value    ${label.vault.reference.entity.attachmentfile.reference}    ${reference}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${updated.label.vault.reference.entity.attachmentfile.reference}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        ${expected_reference}    Get Text    ${updated.label.vault.reference.entity.attachmentfile.reference}
        Verify String Should Contain    ${expected_reference}    ${reference}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot