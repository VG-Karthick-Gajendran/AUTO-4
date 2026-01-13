*** Settings ***
Documentation     This common resource file has all the common keywords
Resource          ../../Config/super.resource


*** Keywords ***
# robocop: disable=unnecessary-string-conversion
Launch Web Application
    [Arguments]    ${browser_name}    ${url}
    [Documentation]    Launch the browser and application depending on the arguments we pass
    ${session}    Run Keyword And Return Status    Get Session Id
    IF    '${session}'=='True'
        Delete All Cookies
        Reload Page
        Go To    ${url}
    ELSE
        Launch Browser    ${browser_name}    ${url}
    END
    Maximize Browser Window
    RETURN    ${session}

Launch Browser
    [Arguments]    ${browser_name}    ${url}    ${width}=1920    ${height}=1080
    [Documentation]    Launch the browser in Chrome, Firefox, Edge, or Safari with a fixed size.
    IF    '${browser_name}'=='Chrome' or '${browser_name}'=='chrome' or '${browser_name}'=='gc'
        Open Chrome Browser    ${url}
        Set Window Position    -8    -8
        Set Window Size    ${width}    ${height}
    ELSE IF    '${browser_name}'=='Firefox' or '${browser_name}'=='firefox' or '${browser_name}'=='ff'
        Open Browser    ${url}    Firefox
        Set Window Position    -8    -8
        Set Window Size    ${width}    ${height}
    ELSE IF    '${browser_name}'=='Microsoft Edge' or '${browser_name}'=='Edge' or '${browser_name}'=='edge'
        Open Browser    ${url}    Edge
        Set Window Position    -8    -8
        Set Window Size    ${width}    ${height}
    ELSE IF    '${browser_name}'=='Safari' or '${browser_name}'=='safari' or '${browser_name}'=='sf'
        Open Browser    ${url}    Safari
        # Safari does not support resizing using SeleniumLibrary
    ELSE IF    '${browser_name}'=='Headless' or '${browser_name}'=='hls'
        Open Headless Chrome    ${url}
        Set Window Position    -8    -8
        Set Window Size    ${width}    ${height}
    ELSE
        Fail    ${browser_name} is not a valid browser
    END

Fail And Take Screenshot
    [Arguments]    ${message}
    [Documentation]    Take a Screenshot Fail the test case and displays message.
    Capture Allure Screenshot
    Fail    ${message}

Read TestData From Excel
    [Arguments]    ${tc_id}    ${sheet_name}
    [Documentation]    Read TestData from excel file for required data.
    ...    Example:
    ...    Read TestData From Excel TC_01 SheetName
    ${expected_data}    Get Ms Excel Row Values Into Dictionary Based On Key    ${EXECDIR}\\Testdata\\Testdata.xlsx    ${tc_id}    ${sheet_name}
    RETURN    ${expected_data}

Update Dynamic Value
    [Arguments]    ${locator}    ${value}
    [Documentation]    It replace the string where ever you want.
    ...    Example:
    ...    web_common.Update Dynamic Value locator replace_string
    ${xpath}    Replace String    ${locator}    replaceText    ${value}
    RETURN    ${xpath}

# ==================  Vijaykc Updated ================== Start
Wait Until Element Is Clickable And Click
    # robocop: disable=unused-variable
    [Arguments]    ${locator}    ${time_out}
    [Documentation]    It will wait until element is clicable and click the element
    FOR    ${key}    IN RANGE    1    ${time_out}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${locator}
        IF    '${status}'=='True'    BREAK
        CONTINUE
    END
    IF    '${status}'=='False'
        Fail And Take Screenshot    Element is not clickable even after waiting for ${time_out}
    END

# Wait Until Element Is Clickable And Click
#     [Arguments]    ${locator}    ${time_out}
#     FOR    ${key}    IN RANGE    1    ${time_out}
#         ${stable}    Run Keyword And Return Status    Element Attribute Value Should Be Stable    ${locator}    data-select2-id
#         ${visible}   Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    2
#         ${clickable}    Run Keyword And Return Status    Click Element In VLMS    ${locator}
#         IF    '${stable}'=='True' and '${visible}'=='True' and '${clickable}'=='True'
#             BREAK
#         END
#     END
#     IF    '${clickable}'=='False'
#         Fail And Take Screenshot    Element is not clickable even after waiting for ${time_out}
#     END

Element Attribute Value Should Be Stable
    [Arguments]    ${locator}    ${attribute}
    ${value1}=    Get Element Attribute    ${locator}    ${attribute}
    Sleep    0.5s
    ${value2}=    Get Element Attribute    ${locator}    ${attribute}
    Should Be Equal    ${value1}    ${value2}

# ==================  Vijaykc Updated ================== End
Scroll To Element
    [Arguments]    ${locator}
    [Documentation]    Scroll until element visible by using coordinates
    ${horizontal_position}    Get Horizontal Position    ${locator}
    ${vertical_position}    Get Vertical Position    ${locator}
    Execute Javascript    window.scrollTo(${horizontal_position},${vertical_position})

Verify String Should Be Equal
    [Arguments]    ${expected}    ${actual}
    [Documentation]    Verify strings should be equal
    ${status}    Run Keyword And Return Status    Should Be Equal    ${expected}    ${actual}    ignore_case=True
    # Log Actual And Expected Results    ${actual}    ${expected}
    IF    '${status}'=='False'    Capture Allure Screenshot

Verify String Should Not Be Equal
    [Arguments]    ${expected}    ${actual}
    [Documentation]    Verify strings should not be equal
    ${status}    Run Keyword And Return Status    Should Not Be Equal    ${expected}    ${actual}
    IF    '${status}'=='False'
        Fail And Take Screenshot    ${expected} is equal to ${actual}
    END

Click And Wait For Element
    # robocop: disable=unused-variable
    [Arguments]    ${click_locator}    ${future_element}    ${message}=None
    [Documentation]    Click Until Next Element is Displayed
    Wait Until Element Is Visible    ${click_locator}    ${SHORT_WAIT}    ${message}
    FOR    ${key}    IN RANGE    1    4
        Click Element In VLMS    ${click_locator}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${future_element}    ${SHORT_WAIT}
        IF    '${status}'=='True'    BREAK
    END
    IF    '${status}'=='False'    Fail And Take Screenshot    ${message}

Click Until Element Is Invisible
    # robocop: disable=unused-variable
    [Arguments]    ${click_locator}
    [Documentation]    click until element is disappears
    Wait Until Element Is Visible    ${click_locator}    ${MEDIUM_WAIT}    ${click_locator} is not visible
    FOR    ${key}    IN RANGE    1    5
        ${wait_status}    Run Keyword And Return Status    Wait Until Element Is Not Visible    ${click_locator}    ${SHORT_WAIT}
        IF    '${wait_status}'=='True'    BREAK
        Javascript Click    ${click_locator}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    IF    '${wait_status}'=='False'    Fail And Take Screenshot    ${click_locator} is still visible

Scroll Till Element Is Visible
    # robocop: disable=unused-variable
    [Arguments]    ${locator}
    [Documentation]    Scroll Till Element is Visible
    FOR    ${key}    IN RANGE    1    4
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    ${SHORT_WAIT}    locator is not visible
        IF    '${status}'=='True'    BREAK
        Scroll To Element    ${locator}
    END
    IF    '${status}'=='False'    Fail And Take Screenshot    ${locator} is not displayed

Verify String Should Contain
    [Arguments]    ${expected}    ${actual}
    [Documentation]    Verify strings should be equal
    ${status}    Run Keyword And Return Status    Should Contain    ${expected}    ${actual}    ignore_case=True
    # Log Actual And Expected Results    ${actual}    ${expected}
    IF    '${status}'=='False'    Capture Allure Screenshot

Verify String Should Not Contain
    [Arguments]    ${expected}    ${actual}
    [Documentation]    Verify String Should not Contain
    ${status}    Run Keyword And Return Status    Should Not Contain    ${expected}    ${actual}
    IF    '${status}'=='False'
        Fail And Take Screenshot    ${expected} does contain ${actual}
    END

Wait Till Loading Icon Is Invisible
    [Arguments]    ${locator}    ${time_out}=60    ${loading_visibility_timeout}=10s
    [Documentation]    Wait Till Loading Icon Is Invisible
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    ${loading_visibility_timeout}
    IF    '${status}'=='True'
        FOR    ${key}    IN RANGE    1    ${time_out}
            ${status}    Run Keyword And Return Status    Element Should Be Visible    ${locator}
            IF    '${status}'=='False'    BREAK
            Wait Until Time    1
        END
        IF    '${status}'=='True'
            Fail And Take Screenshot    Loading Icon is Still Visible
        END
    END

Handle Electronic Sign
    [Arguments]    ${login_user}    ${login_password}    ${option}    ${reason}=None
    [Documentation]    It is Used to handle electronic signature with Submit or Cancel button
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Enabled    ${label.electronic_sign.popup.pre}    ${SHORT_WAIT}
    IF    '${status}' == 'True'
        Wait Until Element Is Visible    ${textbox.electronic_sign.user}    5
        ${loggedin_user}    Get Text    ${label.electronic_sign.popup.loggedin_user}
        Set Test Variable    ${LOGGEDIN_USER}
        @{list}    Split String    ${LOGGEDIN_USER}    -
        ${logged_user}    Set Variable    ${list}[0]
        ${logged_user}    Strip String    ${logged_user}
        IF    '${reason}'!='None'    Select Value From Dropdown    select2-val1_ddlReason-container    ${reason}
        ${status}    Run Keyword And Return Status    Wait Until Element Is Enabled    ${textbox.electronic_sign.user}    ${SHORT_WAIT}
        IF    '${status}'=='True'    Input Text    ${textbox.electronic_sign.user}    ${login_user}
        Input Text    ${textbox.electronic_sign.password}    ${login_password}
        ${button.electronic_sign.newsubmit/cancel}    Update Dynamic Value    ${button.electronic_sign.submit/cancel}    ${option}
        ${date}    Get Current Date
        ${date_time}    Convert Date    ${date}    %d/%m/%Y %I:%M:%S %p
        Click Element In VLMS    ${button.electronic_sign.newsubmit/cancel}
        RETURN    ${logged_user}    ${date_time}
    END

Handle Execution Electronic Sign
    [Arguments]    ${login_user}    ${login_password}
    [Documentation]    It is Used to handle electronic signature with Submit in electronic execution page in test url
    Wait Until Element Is Visible    ${label.test.electronic_sign.popup}    ${MEDIUM_WAIT}
    Wait Until Element Is Visible    ${textbox.test.electronic_sign.user}    ${MEDIUM_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Enabled    ${textbox.test.electronic_sign.user}    ${SHORT_WAIT}
    IF    '${status}'=='True'    Input Text    ${textbox.test.electronic_sign.user}    ${login_user}
    Input Text    ${textbox.test.electronic_sign.password}    ${login_password}
    Click Element In VLMS    ${button.test.electronic_sign.submit/cancel}

Verify Document Is Assigned
    [Arguments]    ${option}    ${msg}
    [Documentation]    This will Verify document is assigned, store document number & Handle Notification pop-up by clicking with Ok or Home button
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.notification_popup}    ${MEDIUM_WAIT}    Notification pop-up is not visible after waiting for ${MEDIUM_WAIT} seconds
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.notification.doc_no}    ${MEDIUM_WAIT}    Document number is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${option}'=='Ok'
        Click Element In VLMS    ${button.notification_popup.ok}
        ${label.module.tab.content.newpage}    Update Dynamic Value    ${label.module.tab.content.page}    ${msg}
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.module.tab.content.newpage}    ${MEDIUM_WAIT}
    ELSE IF    '${option}'=='Home'
        Click Element In VLMS    ${button.notification_popup.home}
        Unselect Frame
        Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.home.task_list}    ${MEDIUM_WAIT}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Submit/Reset Button
    [Arguments]    ${button_option}
    [Documentation]    It is used to select submit or reset button
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${button_option}
    Scroll Till Element Is Visible    ${button.newsubmit/reset}
    Scroll Element Into View    ${button.newsubmit/reset}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Clickable And Click    ${button.newsubmit/reset}    15
    ${status}    Run Keyword And Return Status    Element Should Be Disabled    ${button.newsubmit/reset}
    IF    '${status}'=='False'    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Submit/Reset Button DM
    [Arguments]    ${button_option}
    [Documentation]    It is used to select submit or reset button
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    ${button_option}
    Scroll Till Element Is Visible    ${button.newsubmit/reset}
    Wait Until Element Is Visible    ${button.newsubmit/reset}    ${LONG_WAIT}    
    Wait Until Element Is Clickable And Click    ${button.newsubmit/reset}    15
    ${status}    Run Keyword And Return Status    Element Should Be Disabled    ${button.newsubmit/reset}
    #IF    '${status}'=='False'    Wait Until Progressbar With IFrame    ${LONG_WAIT}    

Verify Success Message
    [Arguments]    ${alert_success_message}    ${button_option}
    [Documentation]    It is used to Verify the success message
    ${label.content.assign.authoring.new_success_message}    Update Dynamic Value    ${label.content.assign.authoring.success_message}    ${alert_success_message}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.content.assign.authoring.new_success_message}    ${MEDIUM_WAIT}    ${alert_success_message} message is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}'=='True'    Log Actual And Expected Results    ${alert_success_message} is Displayed    ${alert_success_message} should be Displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}

Verify Success Message And Click Submit
    [Arguments]    ${button_option}    ${index}
    [Documentation]    It is used to Verify the success message and click submit based on index
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.notification_popup.message}
    ${actual_msg}    Get Text    ${label.notification_popup.message}
    # IF    '${status}'=='True'    Log Actual And Expected Results    ${actual_msg} is Displayed    ${alert_success_message} should be Displayed
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    (${button.notification.newok/cancel})[${index}]    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    (${button.notification.newok/cancel})[${index}]
    IF    '${status}' == 'False'    Javascript Click    (${button.notification.newok/cancel})[${index}]

Verify Notification Popup
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify notification popup and click ok/cancel button
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    ${message}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        # Log Actual And Expected Results    ${message} Is Displayed    ${message} Should be Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${LONG_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}

Verify Notification Popup in External Document
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify notification popup and click ok/cancel button
    ${status}    Run Keyword And Return Status    Wait Until Page Contains    ${message}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        # Log Actual And Expected Results    ${message} Is Displayed    ${message} Should be Displayed
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.External.Document.Saved.Popup}   ${button_option}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}

Verify Multiple Texts In A Page
    [Arguments]    ${text_list}
    [Documentation]    It is used to Verify Texts In A Page
    @{list}    Split String    ${text_list}    |
    FOR    ${key}    IN    @{list}
        ${status}    Run Keyword And Return Status    Wait Until Page Contains    ${key}    ${MEDIUM_WAIT}
        IF    '${status}'=='True'
            # Log Actual And Expected Results    ${key} Message is Displayed    ${key} Message should be Displayed
            IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        END
    END

Enter Comments/Description
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter comments/description in textbox
    ${textbox.common.newcomments/desc}    Update Dynamic Value    ${textbox.common.comments/desc}    ${text_field}
    Wait Until Element Is Visible    ${textbox.common.newcomments/desc}    ${MEDIUM_WAIT}
    Javascript Input Text    ${textbox.common.newcomments/desc}    ${text}

Select The Section
    [Arguments]    ${section_name}
    [Documentation]    Navigate to the section
    ${label.newsection}    Update Dynamic Value    ${label.section}    ${section_name}
    Wait Until Element Is Visible    ${label.newsection}    ${MEDIUM_WAIT}    ${section_name} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${label.newsection}
    Wait Until Time    1
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.newsection}
    IF    '${status}' == 'False'    Javascript Click    ${label.newsection}
    ${section_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.section_view}    ${MEDIUM_WAIT}    The ${section_name} section list is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    ${section_status}=='False'    Log    The ${section_name} section is no data available

Select Target Date
    # robocop: disable=too-many-arguments
    [Arguments]    ${option}    ${calendar_id}    ${year_id}=none    ${month_id}=none    ${year}=none    ${month}=none    ${target_date}=none
    [Documentation]    It is used to select the target date based on selected Option as 'Today' or 'Custom'
    IF    '${option}'=='Today'
        Select Today Date From Calendar    ${calendar_id}
        Wait Until Time    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ELSE IF    '${option}'=='Custom'
        Select Custom Date From Calendar    ${calendar_id}    ${year_id}    ${month_id}    ${year}    ${month}    ${target_date}
        Wait Until Time    2
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END

Select Today Date From Calendar
    [Arguments]    ${calendar_id}
    [Documentation]    Select Today Date From Calendar
    ${button.calendar.newtoday_date}    Update Dynamic Value    ${button.calendar.today_date}    ${calendar_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${button.calendar.newtoday_date}    ${MEDIUM_WAIT}    Today date in Calendar is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Time    2
    Click Element In VLMS    ${button.calendar.newtoday_date}
    Wait Until Time    2

Select Custom Date From Calendar
    [Arguments]    ${calendar_id}    ${year_id}    ${month_id}    ${year}    ${month}    ${target_date}
    [Documentation]    It is used to select custom day, month and year from dropdowns
    ${dropdown.calendar.newyear}    Update Dynamic Value    ${dropdown.calendar.year/month}    ${year_id}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    5
    Wait Until Element Is Visible    ${dropdown.calendar.newyear}    ${MEDIUM_WAIT}    Year dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${year}    Convert To Integer    ${year}
    ${year}    Evaluate    ${year}+1
    ${year}    Convert To String    ${year}
    Select From List By Label    ${dropdown.calendar.newyear}    ${year}
    Wait Until Time    2
    ${dropdown.calendar.newmonth}    Update Dynamic Value    ${dropdown.calendar.year/month}    ${month_id}
    Select From List By Label    ${dropdown.calendar.newmonth}    ${month}
    Wait Until Time    2
    ${button.calendar.date.newoptions}    Update Dynamic Values    ${button.calendar.date.options}    ${target_date}    ${calendar_id}
    Click Element In VLMS    ${button.calendar.date.newoptions}
    Wait Until Time    2

Verify Data Is Cleared
    [Documentation]    It is used to Verify page is reset or not
    Wait Until Element Is Visible    ${dropdown.default.Entity.select}    ${MEDIUM_WAIT}    Default Content is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${dropdown.default.Content_type.select}    ${MEDIUM_WAIT}    Default Content is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${comments}    Get Element Attribute    txtComments    value
    Verify String Should Be Equal    ${comments}    ${EMPTY}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Click View Icon
    [Documentation]    It is used to click view icon
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${icon.common.view}    ${MEDIUM_WAIT}    View Icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.common.view}
    Unselect Frame
    ${icon.common.view.details.newnavigation}    Update Dynamic Value    ${icon.common.view.details.navigation}    Close
    Wait Until Element Is Visible    ${icon.common.view.details.newnavigation}    ${MEDIUM_WAIT}    Close icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}    Frame is not visible after waiting for ${MEDIUM_WAIT} seconds
    Select Frame    ${iframe.library_frame.screen}

Click Navigation Buttons In Screen
    [Arguments]    ${icon}
    [Documentation]    It is used to Click Close, Previous, Next buttons in screen
    Unselect Frame
    ${icon.common.view.details.newnavigation}    Update Dynamic Value    ${icon.common.view.details.navigation}    ${icon}
    Wait Until Element Is Visible    ${icon.common.view.details.newnavigation}    ${MEDIUM_WAIT}    ${icon} icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${icon.common.view.details.newnavigation}
    Select Frame    ${iframe.framecontent}

Enter Text In Mandatory Fields
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    ${textbox.common.mandatory.newtext_field}    Update Dynamic Value    ${textbox.common.mandatory.text_field}    ${text_field}
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.common.mandatory.newtext_field}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Enabled   ${textbox.common.mandatory.newtext_field}
    Wait Until Time    1
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${textbox.common.mandatory.newtext_field}
    IF    '${status}' == 'False'    Javascript Click    ${textbox.common.mandatory.newtext_field}
    Javascript Input Text    ${textbox.common.mandatory.newtext_field}    ${text}

Enter Text In Mandatory Fields DM
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    ${textbox.common.mandatory.newtext_field}    Update Dynamic Value    ${textbox.common.mandatory.text_field}    ${text_field}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.common.mandatory.newtext_field}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${textbox.common.mandatory.newtext_field}
    IF    '${status}' == 'False'    Javascript Click    ${textbox.common.mandatory.newtext_field}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Javascript Input Text    ${textbox.common.mandatory.newtext_field}    ${text}    

Verify Length Of Text Field
    # robocop: disable=unused-variable
    [Arguments]    ${text_field}    ${invalid_text}
    [Documentation]    It is used to Verify Length Of Mandatory Text Field
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${input_text_length}    Get Length    ${invalid_text}
    ${textbox.common.mandatory.newtext_field}    Update Dynamic Value    ${textbox.common.mandatory.text_field}    ${text_field}
    ${actual_text}    Get Element Attribute    ${textbox.common.mandatory.newtext_field}    value
    ${actual_text_length}    Get Length    ${actual_text}
    Run Keyword And Continue On Failure    Should Be Equal As Integers    ${actual_text_length}    50
    Clear Text Field    ${textbox.common.mandatory.newtext_field}

Navigate To Page Title Tab
    [Arguments]    ${tab}
    [Documentation]    It is used to navigate to page title tab
    ${label.content.document.newtab}    Update Dynamic Value    ${label.content.document.tab}    ${tab}
    Wait Until Element Is Visible    ${label.content.document.newtab}    ${MEDIUM_WAIT}    ${tab} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Scroll Element Into View    ${label.content.document.newtab}
    Wait Until Time    2
    ${status}    Run Keyword And Return Status    Wait Until Keyword Succeeds    10s    2s    Click Element In VLMS    ${label.content.document.newtab}
    IF    '${status}' == 'False'
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.content.document.newtab}
        IF    '${status}' == 'False'    Javascript Click    ${label.content.document.newtab}
    END
    Wait Until Time    2

Filter Data
    [Arguments]    ${column}    ${index}    ${input_text}
    [Documentation]    Click view icon and filter data
    Click View Icon
    ${textbox.view_icon.view_details.newfilter_box}    Update Dynamic Values    ${textbox.lbframe_screen.filter_box}    ${column}    ${index}
    Wait Until Element Is Visible    ${textbox.view_icon.view_details.newfilter_box}    ${MEDIUM_WAIT}
    Input Text    ${textbox.view_icon.view_details.newfilter_box}    ${input_text}

Verify Filter Option In View Details Screen
    [Arguments]    ${input_text}
    [Documentation]    Verify Filtered Data In View Details Is Visible
    ${label.view_icon.view_details.newcontent}    Update Dynamic Value    ${label.view_icon.view_details.content}    ${input_text}
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.view_icon.view_details.newcontent}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Verify Reset Clears Filter Data
    [Arguments]    ${value}
    [Documentation]    This Keyword Will Click View Icon and Resets values in View Details Screen
    ${textbox.view_icon.view_details.filter_box.newvalue}    Update Dynamic Value    ${textbox.view_icon.view_details.filter_box.value}    ${value}
    Run Keyword And Continue On Failure    Wait Until Element Is Not Visible    ${textbox.view_icon.view_details.filter_box.newvalue}    ${MEDIUM_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Sort Column In View Details Page
    [Arguments]    ${col_name}
    [Documentation]    This Keyword will Sort Column In View Details Page
    ${label.view_icon.view_details.newcontent}    Update Dynamic Value    ${label.view_icon.view_details.content}    ${col_name}
    Wait Until Element Is Visible    ${label.view_icon.view_details.newcontent}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.view_icon.view_details.newcontent}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Page Number
    [Arguments]    ${page_no}
    [Documentation]    This Keyword will select particular page number
    ${button.newpage_no}    Update Dynamic Value    ${button.page_no}    ${page_no}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.newpage_no}    ${SHORT_WAIT}
    IF    '${status}'=='True'
        Scroll Till Element Is Visible    ${button.newpage_no}
        Wait Until Element Is Clickable And Click    ${button.newpage_no}    5
    END

Verify Page Capacity In View Details Screen
    [Arguments]    ${page_capacity}
    [Documentation]    This Keyword will Verify Page Capacity in View Details Screen i.e no of rows in the page
    Run Keyword And Continue On Failure    Wait Until Element Is Visible    ${label.view_icon.view_details.table_rows}    ${MEDIUM_WAIT}
    ${actual_rows}    Get Element Count    ${label.view_icon.view_details.table_rows}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be True    ${actual_rows} <= ${page_capacity}

Capture Allure Screenshot
    [Documentation]    This Keyword will take screenshot for allure report
    ${png_name}    Get Unique Test Data    Unique
    Screenshot Page    Screenshot${png_name}

Update Dynamic Values
    [Arguments]    ${locator}    ${value1}    ${value2}    ${value3}=None
    [Documentation]    It replace two strings where ever you want.
    ${locator_new}    Replace String    ${locator}    replaceText1    ${value1}
    ${xpath}    Replace String    ${locator_new}    replaceText2    ${value2}
    IF    '${value3}'=='None'
        RETURN    ${xpath}
    ELSE IF    '${value3}'!='None'
        ${xpath1}    Replace String    ${xpath}    replaceText3    ${value3}
        RETURN    ${xpath1}
    END

Verify Confirmation Popup
    [Arguments]    ${message}    ${button_option}
    [Documentation]    It is used to Verify Confirmation popup and click ok/cancel button
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.notification_popup.message}    ${MEDIUM_WAIT}    Message is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${status}'=='True'
        ${actual_msg}    Get Text    ${label.notification_popup.message}
        Verify String Should Contain    ${message}    ${actual_msg}
    END
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}

    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}

Search And Select The Value From The Section
    [Arguments]    ${value}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${label.content.section.search.value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Click Accept Button And Accept The Popup
    [Arguments]    ${message}
    [Documentation]    This keyword will click Accept Button And Accept The Popup
    ${button.common.newbtn_name}    Update Dynamic Value    ${button.common.btn_name}    Accept
    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.common.newbtn_name}    ${MEDIUM_WAIT}
    IF    '${status}'=='True'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Click Button In VLMS    Accept
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Verify Document Notification Popup    ${message}    btnMessageOk
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
    END
    RETURN    ${status}

Get Downloads Folder Path
    [Documentation]    This keyword is used to get downloads path
    ${user_home}    Get Environment Variable    UserProfile
    ${DOWNLOADS_FOLDER}    Set Variable    ${user_home}\\Downloads
    Set Global Variable    ${DOWNLOADS_FOLDER}

Log Actual And Expected Results
    [Documentation]    This Keyword is Used to get Expected and Actual Results in Log file
    [Arguments]    ${actual_result}    ${expected_result}
    Log    ${actual_result}
    Log    ${expected_result}

Start Recording
    [Documentation]    This Keyword Is Used to Start Video Recording
    [Arguments]    ${record}    ${alias}=None
    ${name}    Get Unique Test Data    Unique
    IF    '${VIDEO}'=='True' or '${record}'=='True'    ScreenCapLibrary.Start Video Recording    alias=${alias}    name=Video${name}    fps=10    size_percentage=0.7

Stop Recording
    [Documentation]    This Keyword Is Used to Stop Video Recording
    [Arguments]    ${record}    ${alias}=None
    IF    '${VIDEO}'=='True' or '${record}'=='True'    ScreenCapLibrary.Stop Video Recording    alias=${alias}

Select Framework
    [Arguments]    ${frameworks}
    [Documentation]    This keyword is used to select framework
    # Wait Until Element Is Visible    ${textbox.system.create.entity.search}    ${LONG_WAIT}    Search is not visible after waiting for ${LONG_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    @{select_frameworks}    Split String    ${frameworks}    ,
    FOR    ${key}    IN    @{select_frameworks}
        #Wait Until Element Is Visible    ${textbox.system.create.entity.search}    ${MEDIUM_WAIT}
        Wait Until Time    2
        Wait Until Element Is Enabled    ${textbox.system.create.entity.search}
        Input Text    ${textbox.system.create.entity.search}    ${key}
        ${label.system.create.entity.newframework}    Update Dynamic Value    ${label.system.create.entity.framework}    ${key}
        Wait Until Element Is Visible    ${label.system.create.entity.newframework}    ${MEDIUM_WAIT}    ${key} is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${label.system.create.entity.newframework}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Set Validation Rule For Framework
    [Arguments]    ${criteria_basedon}    ${entity_status_validation}    ${task_dependency}=None    ${predecessor_list}=None
    [Documentation]    This Keyword is used to set validation rule for selected framework
    Wait Until Element Is Visible    ${link.system.create.entity.set_validation_rule}    ${MEDIUM_WAIT}    Validation Rule icon is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${link.system.create.entity.set_validation_rule}
    Unselect Frame
    Wait Until Element Is Visible    ${iframe.library_frame.screen}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.library_frame.screen}
    Wait Until Element Is Visible    ${label.system.create.entity_type.validation_criteria}    ${MEDIUM_WAIT}     Validation Criteria page is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    IF    "${criteria_basedon}"!="None"    Select Value For Radio Button    ValCrtBased    ${criteria_basedon}
    Wait Until Time    3
    IF    "${entity_status_validation}"!="None"     Select Value From Dropdown    ${dropdown.system.create.entity.validation_criteria.status_validation}    ${entity_status_validation}
    Wait Until Time    3
    IF    "${task_dependency}"!="None"
        Select Value For Radio Button    Dependency    ${task_dependency}
        IF    '${task_dependency}'=='rbtDependencyYes'
            ${index}    Set Variable    1
            @{predecessors}    Split String    ${predecessor_list}    ,
            FOR    ${key}    IN    @{predecessors}
                Wait Until Element Is Visible    (${dropdown.assessment.create.template.validation_criteria.predecessor})[${index}]    ${MEDIUM_WAIT}    Predecessor dropdown is not visible after waiting for ${MEDIUM_WAIT} seconds
                Select From List By Label    (${dropdown.assessment.create.template.validation_criteria.predecessor})[${index}]    ${key}
                ${index}    Evaluate    ${index}+1
            END
        END
    END

Validation Criteria
    [Arguments]    ${system_entity_data}    ${val_framework_list}=None
    [Documentation]    This keyword is used to Verify criteria to set validation rule
    IF    'Deliverables' in ${system_entity_data}
        Wait Until Element Is Visible    ${label.System.create.entity.set_validation_rule.deliverables}    ${MEDIUM_WAIT}    Deliverables table is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Click Element In VLMS    ${label.system.create.entity.set_validation_rule.deliverables_table}
        ${checkbox.system.create.entity.set_validation_rule.newdeliverables}    Update Dynamic Value    ${checkbox.system.create.entity.set_validation_rule.deliverables}    ${system_entity_data}[Deliverables]
        Wait Until Element Is Visible    ${checkbox.system.create.entity.set_validation_rule.newdeliverables}   ${SHORT_WAIT}    checkbox is not visible after waiting for ${SHORT_WAIT} seconds
        Wait Until Element Clickable    ${checkbox.system.create.entity.set_validation_rule.newdeliverables}
        ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${checkbox.system.create.entity.set_validation_rule.newdeliverables}
        IF    '${status}' == 'True'
            Wait Until Element Is Clickable And Click    ${checkbox.system.create.entity.set_validation_rule.newdeliverables}    ${MEDIUM_WAIT}
        END
    END
    IF    'ValidationFrameworks' in ${system_entity_data}
        Wait Until Element Is Visible    ${textbox.assessment.create.template.validation_icon.popup.select_frameworks}    ${MEDIUM_WAIT}    FrameWork table is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Time    5
        Click Element In VLMS    ${textbox.assessment.create.template.validation_icon.popup.select_frameworks}
        @{val_frameworks}    Split String    ${val_framework_list}    ,
        FOR    ${value}    IN    @{val_frameworks}
            ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}    Update Dynamic Value    ${checkbox.assessment.create.template.validation_icon.popup.select_framework}    ${value}
            Wait Until Element Is Visible    ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}   ${SHORT_WAIT}    checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Wait Until Element Is Enabled    ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}   ${SHORT_WAIT}    checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Wait Until Element Clickable    ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}
            ${status}    Run Keyword And Return Status    Checkbox Should Not Be Selected    ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}
            IF    '${status}' == 'True'
                Wait Until Element Is Clickable And Click    ${checkbox.assessment.create.template.validation_icon.popup.newselect_framework}    ${MEDIUM_WAIT}
            END
        END
    END
    Click Button    ${checkbox.system.create.entity.set_validation_rule.deliverables.save}
    Verify Success Message    ${system_entity_data}[SuccessMessage]    btnMessageOk
    Unselect Frame
    Wait Until Element Is Visible    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}    ${MEDIUM_WAIT}    Close button is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${button.content.author.document.trace_matrix.uncovered_test_cases.close}
    Wait Until Element Is Visible    ${iframe.framecontent}    ${MEDIUM_WAIT}
    Select Frame    ${iframe.framecontent}
    IF    'Deliverables' in ${system_entity_data}
        Wait Until Element Is Visible    ${label.system.create.entity_type}    ${MEDIUM_WAIT}    Create Entity type page is not visible after waiting for ${MEDIUM_WAIT} seconds
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    END

Delete A Row From The Table
    [Arguments]    ${select_row_to_delete}
    [Documentation]    This keyword is used to Delete a Row From The Table
    ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${select_row_to_delete}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${MEDIUM_WAIT}    ${select_row_to_delete} row is not visible after waiting for ${MEDIUM_WAIT} seconds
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

Add/Insert A Row In The Table
    [Arguments]    ${select_row_to_insert}    ${function}=Insert
    [Documentation]    This keyword is used to Insert/Add a Row In The Table
    Wait Until Element Is Visible    ${icon.content.author.content_library.create.table.add_row}    ${MEDIUM_WAIT}    Add Icon is not displaying after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_before_insert}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    IF    '${function}'=='Insert'
        ${label.content.author.content_library.create.add_row.newrow_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.row_no}    ${select_row_to_insert}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newrow_no}    ${LONG_WAIT}    ${select_row_to_insert} row is not visible after waiting for ${LONG_WAIT} seconds
        Click Element In VLMS    ${label.content.author.content_library.create.add_row.newrow_no}
        ${label.content.author.content_library.create.add_row.newselected_row_no}    Update Dynamic Value    ${label.content.author.content_library.create.add_row.selected_row_no}    ${select_row_to_insert}
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Element Is Visible    ${label.content.author.content_library.create.add_row.newselected_row_no}    ${MEDIUM_WAIT}    selected row is not visible after waiting for ${MEDIUM_WAIT} seconds
        Click Element In VLMS    ${icon.content.author.content_library.create.table.insert_row}
    ELSE IF    '${function}'=='Add'
        Click Element In VLMS    ${icon.content.author.content_library.create.table.add_row}
    END
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${row_count_after_insert}    Get Element Count    ${label.content.author.content_library.create.content_table.rows}
    ${exp_count}    Evaluate    ${row_count_before_insert}+1
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Run Keyword And Continue On Failure    Should Be Equal    ${row_count_after_insert}    ${exp_count}
    RETURN    ${row_count_after_insert}

Navigate To Entity And Expand Tree View
    [Arguments]    ${tree_view}    ${entity_name}
    [Documentation]    It is used to expand tree view to operational qualification
    # Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Top Menu Icons  Inventory
    Select Frame    ${iframe.framecontent}
    Wait Until Element Is Visible    ${label.home.inventory}    ${MEDIUM_WAIT}    Inventory is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Navigate To Page Title Tab   Default
    Navigate To Page Title Tab    Entity
    Expand Tree View   ${SITE_NAME}    Treeview    ${tree_view}    ${entity_name}

Select Value From Table Dropdown
    [Arguments]    ${value}
    [Documentation]    This keyword is used to select entity from list of entities.
    Wait Until Element Is Visible    ${label.content.assign.document.initiate.entity_search}    ${MEDIUM_WAIT}
    Click Element In VLMS    ${label.content.assign.document.initiate.entity_search}
    Input Text    ${label.content.assign.document.initiate.entity_search}    ${value}
    Wait Until Time    1
    ${label.content.assign.document.initiate.newentity}    Update Dynamic Value    ${label.content.assign.document.initiate.entity}    ${value}
    Wait Until Element Is Visible    ${label.content.assign.document.initiate.newentity}    ${MEDIUM_WAIT}    ${value} message is not visible after waiting for ${MEDIUM_WAIT} seconds
    Click Element In VLMS    ${label.content.assign.document.initiate.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Get Login Username
    [Documentation]    This keyword is used to get login username
    Unselect Frame
    Wait Until Progressbar    ${MEDIUM_WAIT}
    Javascript Click    ${label.home.login_name}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    ${LOGIN_NAME}    Get Text    ${label.home.profile_name}
    Set Suite Variable    ${LOGIN_NAME}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Javascript Click    ${label.home.login_name}
    Wait Until Progressbar    ${MEDIUM_WAIT}
    RETURN    ${LOGIN_NAME}

Get Timezone
    [Documentation]    This keyword is used to get timezone
    Unselect Frame
    Wait Until Element Is Visible    ${label.home.time_zone}    ${MEDIUM_WAIT}
    ${TIME_ZONE}    Get Text    ${label.home.time_zone}
    Set Suite Variable    ${TIME_ZONE}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    RETURN    ${TIME_ZONE}

Verify And Submit Electronic Signature
    [Arguments]    ${login_user}    ${login_password}    ${exception_data}    ${activity}
    [Documentation]    This keyword is used to Verify electronic signature popup and submit it
    ${expected_date_and_time}    Get Current Date    result_format=%d/%m/%Y %I:%M
    Verify Electronic Signature    ${activity}    ${expected_date_and_time}    ${login_user}
    Handle Electronic Sign    ${login_user}    ${login_password}    Submit    ${exception_data}[ReasonForEsign]

Verify Electronic Signature
    [Arguments]    ${expected_activity}    ${expected_date_and_time}    ${logged_in_user}
    [Documentation]    This keyword is used to Verify activity, date and time and logged_in from electronic sign
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${actual_activity}    Get Text    ${label.execution.execute.returned_deviation.esign.activity}
    Verify String Should Be Equal    ${expected_activity}    ${actual_activity}
    ${actual_date_and_time}    Get Text    ${label.execution.execute.returned_deviation.esign.date_and_time}
    Verify String Should Contain    ${actual_date_and_time}    ${expected_date_and_time}
    ${actual_username}    Get Text    ${label.electronic_sign.popup.loggedin_user}
    ${ESIGN_USER}    Set Variable    [${logged_in_user}] - Title
    Set Suite Variable    ${ESIGN_USER}
    Verify String Should Be Equal    ${ESIGN_USER}    ${actual_username}
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot

Select Answers For Questions In Decision Tree
    [Arguments]    ${grid_list}    ${button_name}
    [Documentation]    It is used to select answers for questions in decision tree
    @{list}    Split String    ${grid_list}    |
    ${index}    Set Variable    1
    FOR    ${key}    IN    @{list}
        ${index}    Convert To String    ${index}
        ${label.decision_tree.question.newoption}    Update Dynamic Values    ${label.decision_tree.question.option}    ${index}    ${key}
        Wait Until Element Is Visible    ${label.decision_tree.question.newoption}    ${SHORT_WAIT}
        Wait Until Keyword Succeeds    10s    2s    Click Element In VLMS    ${label.decision_tree.question.newoption}
        ${index}    Evaluate    ${index}+1
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.content.author.doc.decision_tree.justification}    2s
        IF    '${status}'=='True'    Input Text    ${textbox.content.author.doc.decision_tree.justification}    Test
        Select Previous/Next Button In Decision Tree    Next
        ${status1}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.content.author.doc.decision_tree.complete}    2s
        IF    '${status1}'=='True'    BREAK
    END
    Click Button In VLMS    ${button_name}

Select Answers For Questions In Author Content Gerneration Decision Tree 
    [Arguments]    ${content_Data}    ${grid_list}    ${button_name}
    [Documentation]    It is used to select answers for questions in decision tree
    @{list}    Split String    ${grid_list}    ,
    ${index}    Set Variable    1
    FOR    ${key}    IN    @{list}
        ${index}    Convert To String    ${index}
        ${label.decision_tree.question.newoption}    Update Dynamic Values    ${label.decision_tree.question.option}    ${index}    ${key}
        Wait Until Element Is Visible    ${label.decision_tree.question.newoption}    ${SHORT_WAIT}
        Wait Until Keyword Succeeds    10s    2s    Click Element In VLMS    ${label.decision_tree.question.newoption}
        ${index}    Evaluate    ${index}+1
        Wait Until Time    1
        ${status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${textbox.content.author.doc.decision_tree.justification}    2s
        IF    '${status}'=='True'    Input Text    ${textbox.content.author.doc.decision_tree.justification}    Test
        Select Previous/Next Button In Decision Tree    Next
        ${status1}    Run Keyword And Return Status    Wait Until Element Is Visible    ${button.content.author.doc.decision_tree.complete}    2s
        IF    '${status1}'=='True'    BREAK
    END
    Click Button In VLMS   Complete 
    Verify Confirmation Popup    ${content_Data}[Do you want to complete the action?]   ${content_Data}[CompletActionFor_DecisionTree]   

Select Entity/Entity Type Using Filter
    [Arguments]    ${entity_list}    ${id}=GridLookup_B-1    ${fields_id}=GridLookup
    [Documentation]    This keyword is used to select entities or entity types
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${dropdown.project.create.project.newentity}    Update Dynamic Value     ${dropdown.project.create.project.entity}    ${id}
    Click Element In VLMS   ${dropdown.project.create.project.newentity}
    @{list}    Split String    ${entity_list}    ,
    FOR    ${key}    IN    @{list}
        ${textbox.system.create.bind_task.entity.newsearch}    Update Dynamic Value    ${textbox.system.create.bind_task.entity.search}    ${fields_id}
        Wait Until Element Is Visible    ${textbox.system.create.bind_task.entity.newsearch}    ${MEDIUM_WAIT}    Entity search box is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    1
        Input Text    ${textbox.system.create.bind_task.entity.newsearch}    ${key}
        ${checkbox.system.create.bind_task.newentity}    Update Dynamic Value    ${checkbox.system.create.bind_task.entity}    ${key}
        Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Entity checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Wait Until Time    1
        Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}    Entity checkbox is not visible after waiting for ${MEDIUM_WAIT} seconds
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
        IF    '${status}'=='False'    Javascript Click    ${checkbox.system.create.bind_task.newentity}
        IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        Clear Element Text    ${textbox.system.create.bind_task.entity.newsearch}
    END
    ${button.system.create.bind_task.entity.newsave}    Update Dynamic Value    ${button.system.create.bind_task.entity.save}    ${fields_id}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.system.create.bind_task.entity.newsave}
    IF    '${status}' == 'False'    Javascript Click    ${button.system.create.bind_task.entity.newsave}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Select Multiple Checkboxes In A Screen
    [Arguments]    ${locator}    ${select_count}
    [Documentation]    This keyword is used to Select Multiple Checkboxes In A Screen
    ${count}    Get Element Count    ${locator}
    ${status}    Run Keyword And Return Status    Should Be True    ${select_count}<${count}
    IF    '${status}'=='True'
        FOR    ${index}    IN RANGE    1    ${select_count}+1
            Wait Until Element Is Visible    (${locator})[${index}]    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Select Checkbox    (${locator})[${index}]
        END
    ELSE
        FOR    ${index}    IN RANGE    1    ${count}+1
            Wait Until Element Is Visible    (${locator})[${index}]    ${SHORT_WAIT}    Checkbox is not visible after waiting for ${SHORT_WAIT} seconds
            Select Checkbox    (${locator})[${index}]
        END
    END

Select Task From The Section
    [Arguments]    ${section_name}    ${col_name}    ${col_value}    ${section_value}
    [Documentation]    It is used to Select Task From The Section
    Select The Section    ${section_name}
    ${label.section.newcol_name}    Update Dynamic Value    ${label.section.col_name}    ${col_name}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.section.newcol_name}    ${MEDIUM_WAIT}    ${col_name}
    Click Element In VLMS    ${label.section.newcol_name}
    ${label.section.newtask_id}    Update Dynamic Values    ${label.section.task_id}    ${col_value}    ${section_value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.section.newtask_id}    ${MEDIUM_WAIT}    ${col_value}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.section.newtask_id}
    IF    '${status}'=='False'
        Wait Until Progressbar With IFrame    ${LONG_WAIT}
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.section.newtask_id}
        IF    '${status}' == 'False'    Javascript Click    ${label.section.newtask_id}
    END

Search And Select The Value From The Section with Enter Key
    [Arguments]    ${value}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Press Keys    None    ENTER
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.content.section.search_icon}
    IF    '${status}' == 'False'    Javascript Click    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Value    ${label.content.section.search.doc_no}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.content.section.search.value}
    IF    '${status}' == 'False'    Javascript Click    ${label.content.section.search.value}

Read Excel Column Values
    [Documentation]    This keyword is used to read excel column datas
    ${sheet}    Read Excel As Table    ${EXECDIR}\\Testdata\\GlobalVariables.xlsx    Variables
    ${variables}    Get Dictionary Keys    ${sheet}
    ${VAR_VALUE}    Get Dictionary Values    ${sheet}
    FOR    ${index}    ${VAR_NAME}    IN ENUMERATE    @{variables}
        Set Global Variable    ${VAR_NAME}    ${VAR_VALUE}[${index}]
    END

Search And Select The Value From The Section by Index
    [Arguments]    ${value}    ${index}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${icon.content.section.search_icon}
    IF    '${status}' == 'False'    Javascript Click    ${icon.content.section.search_icon}
    ${label.content.section.search.value}    Update Dynamic Values    ${label.content.section.search.doc_no.index}    ${value}    ${index}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${label.content.section.search.value}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${label.content.section.search.value}
    IF    '${status}' == 'False'    Javascript Click    ${label.content.section.search.value}

Verify Mandatory Field Alert
    [Arguments]    ${Message}    ${button_option}
    [Documentation]    This key word is use to verify the mandatory field alert from notification
    Select Submit/Reset Button    Submit
    Verify Multiple Texts In A Page    ${Message}
    ${button.notification.newok/cancel}    Update Dynamic Value    ${button.notification.ok/cancel}    ${button_option}
    Wait Until Element Is Visible    ${button.notification.newok/cancel}    ${MEDIUM_WAIT}    ${button_option} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.notification.newok/cancel}
    IF    '${status}' == 'False'    Javascript Click    ${button.notification.newok/cancel}

Search And Select The Value From The Section And Terminate The Value
    [Arguments]    ${value}    ${message}    ${button_option}
    [Documentation]    It is used to Search for given Value and select it from the section
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Enter Text In Mandatory Fields    Search    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${icon.content.section.search_icon}
    ${new.label.selectiongrid.remove.checkbox}    Update Dynamic Value    ${label.selectiongrid.remove.checkbox}    ${value}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${new.label.selectiongrid.remove.checkbox}    ${MEDIUM_WAIT}    ${value} is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${SCREENSHOT}'=='True'    Capture Allure Screenshot
    Click Element In VLMS    ${new.label.selectiongrid.remove.checkbox}
    Click Element In VLMS    ${label.selection.headgrid.remove}
    Enter Comments/Description    val1_txtReason    Remove
    Select Submit/Reset Button    TermYes
    Verify Confirmation Popup    ${message}    ${button_option}

Select Document Using Filter For Bind New Entity
    [Arguments]    ${docno}    ${id}=txtSearchDocNo_B-1    ${fields_id}=txtSearchDocNo
    [Documentation]    This keyword is used to select entities or entity types
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    ${dropdown.project.create.project.newentity}    Update Dynamic Value     ${dropdown.project.create.project.entity}    ${id}
    Click Element In VLMS   ${dropdown.project.create.project.newentity}
    ${textbox.system.create.bind_task.entity.newsearch}    Update Dynamic Value    ${textbox.system.create.bind_task.entity.search}    ${fields_id}
    Wait Until Element Is Visible    ${textbox.system.create.bind_task.entity.newsearch}    ${MEDIUM_WAIT}    Entity search box is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Time    1
    Input Text    ${textbox.system.create.bind_task.entity.newsearch}    ${docno}
    ${checkbox.system.create.bind_task.newentity}    Update Dynamic Values    ${label.system.create.bind_task.newentity.docno}    ${fields_id}    ${docno}
    Wait Until Element Is Visible    ${checkbox.system.create.bind_task.newentity}    ${MEDIUM_WAIT}
    Scroll To Element    ${checkbox.system.create.bind_task.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Click Element In VLMS    ${checkbox.system.create.bind_task.newentity}
    Wait Until Progressbar With IFrame    ${LONG_WAIT}

Enter Text In TextBox
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    ${textbox.common.mandatory.newtext_field}    Update Dynamic Value    ${textbox.common.mandatory.textbox}    ${text_field}
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.common.mandatory.newtext_field}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Enabled   ${textbox.common.mandatory.newtext_field}
    Wait Until Time    1
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${textbox.common.mandatory.newtext_field}
    IF    '${status}' == 'False'    Javascript Click    ${textbox.common.mandatory.newtext_field}
    Javascript Input Text    ${textbox.common.mandatory.newtext_field}    ${text}

Enter Text In Mandatory Fields Entity Version
    [Arguments]    ${text_field}    ${text}
    [Documentation]    This keyword is used to enter text in mandatory textbox field
    ${textbox.entityversion.mandatory.text_field.new}    Update Dynamic Value    ${textbox.entityversion.mandatory.text_field}    ${text_field}
    #Wait Until Progressbar With IFrame    ${LONG_WAIT}
    Wait Until Element Is Visible    ${textbox.entityversion.mandatory.text_field.new}    ${MEDIUM_WAIT}    ${text_field} is not visible after waiting for ${MEDIUM_WAIT} seconds
    Wait Until Element Is Enabled   ${textbox.entityversion.mandatory.text_field.new}
    Wait Until Time    1
    Javascript Click    ${textbox.entityversion.mandatory.text_field.new}
    Javascript Input Text    ${textbox.entityversion.mandatory.text_field.new}    ${text}

Click Element In VLMS
    [Arguments]    ${locator}
    [Documentation]    It is used to Click Element In VLMS
    Wait Until Element Is Visible    ${locator}    ${MEDIUM_WAIT}    ${locator} is not visible after waiting for ${MEDIUM_WAIT} seconds
    ${status}    Run Keyword And Return Status    Click Element    ${locator}
    IF    '${status}' == 'False'    Javascript Click    ${locator}
