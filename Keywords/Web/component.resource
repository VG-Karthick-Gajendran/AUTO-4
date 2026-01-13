*** Settings ***
Documentation     This component resource file has all the common component keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Select Value For Radio Button
    [Arguments]    ${group_name}    ${value}
    [Documentation]    This keyword is used to select radio button
    ${radiobutton.common.newvalue}    Update Dynamic Value    ${radiobutton.common.value}    ${value}
    Wait Until Element Is Visible    ${radiobutton.common.newvalue}    ${LONG_WAIT}
    Scroll Element Into View    ${radiobutton.common.newvalue}
    wait until time    2
    ${status}    Run Keyword And Return Status    Radio Button Should Be Set To    ${group_name}    ${value}
    IF    '${status}' == 'False'
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${radiobutton.common.newvalue}
        IF    '${status}' == 'False'
            ${radiobutton.common.newvalue}    Update Dynamic Value    (//label[contains(@for,'replaceText')])[1]    ${value}
            Wait Until Element Is Visible    ${radiobutton.common.newvalue}    ${LONG_WAIT}
            ${status}    Run Keyword And Return Status    Click Element In VLMS    ${radiobutton.common.newvalue}
            IF    '${status}' == 'False'    Javascript Click    ${radiobutton.common.newvalue}
        END
    END

Select Value From Dropdown
    [Arguments]    ${dropdown_name}    ${dropdown_value}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Time    2
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.common.select.value}    ${dropdown_value}
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${dropdown.common.select.newvalue}
    Wait Until Time    2
    Click Element In VLMS    ${dropdown.common.select.newvalue}
    
Select Value From Dropdown with first value
    [Arguments]    ${dropdown_name}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${updated.dropdown.execution.assign.first.document.number}    Update Dynamic Value    ${dropdown.execution.assign.first.document.number}    ${dropdown_name}
    Wait Until Element Is Visible    ${updated.dropdown.execution.assign.first.document.number}    ${MEDIUM_WAIT}    drpdown value is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${document_no}    Get Text    ${updated.dropdown.execution.assign.first.document.number}
    Set Variable    ${document_no}
    Set Suite Variable    ${document_no}
    Scroll Element Into View    ${updated.dropdown.execution.assign.first.document.number}
    Wait Until Time    2
    Click Element In VLMS    ${updated.dropdown.execution.assign.first.document.number}


Select Value From Dropdown with Text
    [Arguments]    ${dropdown_name}    ${dropdown_value}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Time    2
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${dropdown.common.select.newvalue}    Update Dynamic Value    ${dropdown.common.select.value.with.Text}    ${dropdown_value}
    Scroll Element Into View    ${dropdown.common.select.newvalue}
    Wait Until Time    2
    Wait Until Element Is Visible    ${dropdown.common.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${dropdown.common.select.newvalue}    

Select Dropdown Value With Partial Text
    [Arguments]    ${dropdown_name}    ${dropdown_value}    ${not_contain_value}=None
    [Documentation]    This keyword is used to select value dropdown with partial text using contains
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    IF    '${not_contain_value}' != 'None'
        ${dropdown.route_for.select.newvalue}    Update Dynamic Values    ${dropdown.route_for.select.value.notcontains}    ${dropdown_value}    ${not_contain_value}
        Wait Until Element Is Visible    ${dropdown.route_for.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.route_for.select.newvalue}
    ELSE
        ${dropdown.route_for.select.newvalue}    Update Dynamic Value    ${dropdown.route_for.select.value}    ${dropdown_value}
        Wait Until Element Is Visible    ${dropdown.route_for.select.newvalue}    ${MEDIUM_WAIT}    ${dropdown_value} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${dropdown.route_for.select.newvalue}
    END

Click Button In VLMS
    [Arguments]    ${button_name}
    [Documentation]    This keyword is used to click button in VLMS
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    ${button_name}
    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${LONG_WAIT}    ${button_name} button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${button.common.newbtn_name}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.common.newbtn_name}
    IF    '${status}' == 'False'    Javascript Click    ${button.common.newbtn_name}

Click Button In VLMS with Contains ID
    [Arguments]    ${button_name}
    [Documentation]    This keyword is used to click button in VLMS
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.click.element.Contains.ID}    ${button_name}
    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${LONG_WAIT}    ${button_name} button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${button.common.newbtn_name}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.common.newbtn_name}
    IF    '${status}' == 'False'    Javascript Click    ${button.common.newbtn_name}

Select Value For Radio Button with label
    [Arguments]    ${group_name}    ${value}
    [Documentation]    This keyword is used to select radio button
    ${radiobutton.common.newvalue}    Update Dynamic Value    ${radiobutton.common.value}    ${value}
    Wait Until Element Is Visible    ${radiobutton.common.newvalue}    ${LONG_WAIT}
    Scroll Element Into View    ${radiobutton.common.newvalue}
    ${status}    Run Keyword And Return Status    Radio Button Should Be Set To    ${group_name}    ${value}
    IF    '${status}' == 'False'
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${radiobutton.common.newvalue}
        IF    '${status}' == 'False'    Javascript Click    ${radiobutton.common.newvalue}
    END

Select Value From Dropdown with Last Value
    [Arguments]    ${dropdown_name}
    [Documentation]    This keyword is used to select value from a dropdown
    ${dropdown.common.newselect}    Update Dynamic Value    ${dropdown.common.select}    ${dropdown_name}
    Wait Until Element Is Visible    ${dropdown.common.newselect}    ${MEDIUM_WAIT}    ${dropdown_name} dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Till Element Is Visible    ${dropdown.common.newselect}
    Wait Until Element Is Clickable And Click    ${dropdown.common.newselect}    15
    ${updated.dropdown.execution.assign.last.document.number}    Update Dynamic Value    ${dropdown.execution.assign.last.document.number}    ${dropdown_name}
    Wait Until Element Is Visible    ${updated.dropdown.execution.assign.last.document.number}    ${MEDIUM_WAIT}    drpdown value is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${document_no}    Get Text    ${updated.dropdown.execution.assign.last.document.number}
    Set Variable    ${document_no}
    Set Suite Variable    ${document_no}
    Scroll Element Into View    ${updated.dropdown.execution.assign.last.document.number}
    Wait Until Time    2
    Click Element In VLMS    ${updated.dropdown.execution.assign.last.document.number}
