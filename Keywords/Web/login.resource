*** Settings ***
Documentation     This login resource file has all the login keywords
Resource          ../../Config/super.resource

*** Keywords ***
Login To VLMS Application
    [Arguments]    ${app_url}    ${username}    ${password}
    [Documentation]    Login To VLMS Application
    Launch Web Application    ${BROWSER_NAME}    ${app_url}
    Wait Until Element Is Visible    ${textbox.login.username}    ${LONG_WAIT}    Login page is not visible after waiting for ${LONG_WAIT} seconds
    Input Text    ${textbox.login.username}    ${username}
    Input Text    ${textbox.login.password}    ${password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    Wait Until Element Is Visible    ${icon.home}    ${LONG_WAIT}    Home page is not visible after waiting for ${LONG_WAIT} seconds

Login to Application
    [Arguments]    ${username}    ${password}
    [Documentation]    Login To VLMS Application
    Wait Until Element Is Visible    ${textbox.login.username}    ${LONG_WAIT}    Login page is not visible after waiting for ${LONG_WAIT} seconds
    Input Text    ${textbox.login.username}    ${username}
    Input Text    ${textbox.login.password}    ${password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    Wait Until Element Is Visible    ${icon.home}    ${LONG_WAIT}    Home page is not visible after waiting for ${LONG_WAIT} seconds

Login To VLMS Application With Reset Password
    [Arguments]    ${app_url}    ${username}    ${password}    ${user_data}    ${USER_ID}
    [Documentation]    Login To VLMS Application
    Launch Web Application    ${BROWSER_NAME}    ${app_url}
    Wait Until Element Is Visible    ${textbox.login.username}    ${LONG_WAIT}    Login page is not visible after waiting for ${LONG_WAIT} seconds
    Input Text    ${textbox.login.username}    ${username}
    Input Text    ${textbox.login.password}    ${password}
    ${button.newsubmit/reset}    Update Dynamic Value    ${button.submit/reset}    Submit
    ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
    IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    ${alert_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.home.expire_password_alert}    ${SHORT_WAIT}    Expire password alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    ${invaliduserid_status}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.invalid.userid.password.alert}    ${SHORT_WAIT}    invalid userid alert is not visible after waiting for ${MEDIUM_WAIT} seconds
    IF    '${alert_status}'=='True'    Click Button In VLMS    Ok
    ${Login_password_reset}    Run Keyword And Return Status    Wait Until Element Is Visible    ${label.fresh.password.registration}    ${SHORT_WAIT}
    IF    '${Login_password_reset}'=='True'    
        Click Element In VLMS    ${label.fresh.password.registration}
        Enter Text In Mandatory Fields    Confirmpassword    ${password}
        Log   ${password}
        Wait Until Time    5
        Press Keys    None    RETURN
        Wait Until Time    5
        Input Text    //input[@id="txtPassword"]    ${user_data}[New_Password]
        #Enter Text In Mandatory Fields    password    ${user_data}[New_Password]
        Enter Text In Mandatory Fields    Rpassword    ${user_data}[New_Password]
        Click Button In VLMS    Submit
        Verify Confirmation Popup    Temporary Login Password has been Changed    btnMessageOk
        Input Text    ${textbox.login.username}    ${USER_ID}
        Input Text    ${textbox.login.password}    ${user_data}[New_Password]
        ${status}    Run Keyword And Return Status    Click Element In VLMS    ${button.newsubmit/reset}
        IF    '${status}' == 'False'    Javascript Click    ${button.newsubmit/reset}
    END
    Wait Until Element Is Visible    ${icon.home}    ${LONG_WAIT}    Home page is not visible after waiting for ${LONG_WAIT} seconds
