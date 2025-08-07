*** Variables ***
${ADD_CUSTOMER_BUTTON}    id=add-customer
${FIRST_NAME_FIELD}       id=firstName
${LAST_NAME_FIELD}        id=lastName
${EMAIL_FIELD}            id=email
${CITY_FIELD}             id=inputCity
${SUBMIT_BUTTON}          css=.btn-primary
${SUCCESS_ALERT}          css=.alert-success
${SEARCH_FIELD}           id=search-customers
${SEARCH_BUTTON}          id=search-btn
${CUSTOMER_TABLE}         css=#customers-table

*** Keywords ***
Click Add Customer
    Click Button    ${ADD_CUSTOMER_BUTTON}

Input Customer First Name
    [Arguments]    ${first_name}
    Input Text    ${FIRST_NAME_FIELD}    ${first_name}

Input Customer Last Name
    [Arguments]    ${last_name}
    Input Text    ${LAST_NAME_FIELD}    ${last_name}

Input Customer Email
    [Arguments]    ${email}
    Input Text    ${EMAIL_FIELD}    ${email}

Input Customer City
    [Arguments]    ${city}
    Input Text    ${CITY_FIELD}    ${city}

Submit Customer Form
    Click Button    ${SUBMIT_BUTTON}

Verify Customer Added Successfully
    Wait Until Element Is Visible    ${SUCCESS_ALERT}
    Element Should Contain    ${SUCCESS_ALERT}    Success! New customer added.

Search For Customer
    [Arguments]    ${search_term}
    Input Text    ${SEARCH_FIELD}    ${search_term}
    Click Button    ${SEARCH_BUTTON}

Verify Customer In Results
    [Arguments]    ${expected_name}
    Wait Until Element Is Visible    ${CUSTOMER_TABLE}
    Table Should Contain    ${CUSTOMER_TABLE}    ${expected_name}