*** Variables ***
${LOGIN_URL}           https://automationplayground.com/crm/index.html
${EMAIL_FIELD}         id=email-id
${PASSWORD_FIELD}      id=password
${SUBMIT_BUTTON}       id=submit-id
${ERROR_MESSAGE}       css=.alert-danger

*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    chrome
    Maximize Browser Window
    Set Selenium Implicit Wait    10s

Input Email
    [Arguments]    ${email}
    Input Text    ${EMAIL_FIELD}    ${email}

Input Password
    [Arguments]    ${password}
    Input Text    ${PASSWORD_FIELD}    ${password}

Click Submit
    Click Button    ${SUBMIT_BUTTON}

Error Message Should Be Visible
    Element Should Be Visible    ${ERROR_MESSAGE}