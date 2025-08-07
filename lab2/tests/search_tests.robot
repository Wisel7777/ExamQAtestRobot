*** Settings ***
Resource    ../resources/common.robot
Test Setup    Begin Web Test
Test Teardown    End Web Test

*** Test Cases ***
Search For Existing Customer Should Return Results
    Valid Login
    Add New Customer
    ...    ${CUSTOMER_FIRST_NAME}
    ...    ${CUSTOMER_LAST_NAME}
    ...    ${CUSTOMER_EMAIL}
    ...    ${CUSTOMER_CITY}
    Search For Customer    ${CUSTOMER_FIRST_NAME}
    Verify Customer In Results    ${CUSTOMER_FIRST_NAME} ${CUSTOMER_LAST_NAME}

Search For Non-Existing Customer Should Return No Results
    Valid Login
    Search For Customer    NonExistingCustomer
    Page Should Contain    No customers found

    