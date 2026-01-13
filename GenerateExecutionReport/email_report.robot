*** Settings ***
Documentation     This suite contains test case to trigger build results in mail and Generate Test Execution report in different formats
Suite Setup        Run Keywords    Read Excel Column Values    AND    Start Recording    False    PF1
Suite Teardown    Close All Browsers
Test Tags         test:retry(1)
Resource          ../Config/super.resource


*** Test Cases ***
Trigger Build Results Email
    [Tags]    mail
    [Documentation]    This Test Case will trigger mail to defined users with build results and attachments
    # ${user_name}    Get Environment Variable    ${EMAIL_USERNAME}
    # ${password}    Get Environment Variable    ${EMAIL_PASSWORD}
    ${user_name}    set Variable    ${EMAIL_USERNAME}
    ${password}    set Variable    ${EMAIL_PASSWORD}
    ${send_to}    Create List    syedmushafa.basha@valgenesis.com    karthick.gajendran@valgenesis.com    
    ${subject}    Set Variable    Execution Results
    Read Specific Data From Html And Write To File    ${BASE_URL}    ${EXECDIR}\\Results\\output.xml    ${EXECDIR}\\Results\\metrics.html    ${CURDIR}\\subject
    ${body}    Get File    ${CURDIR}\\subject.txt
    Remove File    ${CURDIR}\\subject.txt
    ${attachments}    Create List    ${EXECDIR}\\Results\\log.html    ${EXECDIR}\\Results\\report.html    ${EXECDIR}\\Results\\output.xml
    Send Mail    ${user_name}    ${send_to}    ${subject}    ${body}    ${attachments}    smtp.valgenesis.in    ${user_name}    ${password}

Generate Test Execution Report
    [Documentation]    Generate Automation Execution Report In HTML Format
    [Tags]    Report
    ${output_xml_path}    Set Variable    ${EXECDIR}\\output.xml
    Read Html Xml And Write Html    ${BASE_URL}    ${output_xml_path}    ${EXECDIR}\\VLMS_Test_Execution_Report    Local

Generate Test Execution In Word
    [Documentation]    Generate Test Execution Report In Word Format
    Pdf To Word    ${EXECDIR}\\VLMS_Test_Execution_Report.pdf    ${EXECDIR}\\VLMS_Test_Execution_Report.docx
