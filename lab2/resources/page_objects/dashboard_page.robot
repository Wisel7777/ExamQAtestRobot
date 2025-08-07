*** Variables ***
${LOGOUT_LINK}          link=Sign Out
${CUSTOMERS_LINK}       link=Customers

*** Keywords ***
Verify Dashboard Page Loaded
    Wait Until Page Contains    Customer Service
    Page Should Contain Element    ${LOGOUT_LINK}

Navigate To Customers Page
    Click Link    ${CUSTOMERS_LINK}