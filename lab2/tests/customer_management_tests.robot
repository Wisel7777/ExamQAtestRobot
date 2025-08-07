*** Settings ***
Resource    ../resources/common.robot
Test Setup    Begin Web Test
Test Teardown    End Web Test

*** Test Cases ***
Add New Customer Should Succeed
    Valid Login
    Add New Customer
    ...    ${CUSTOMER_FIRST_NAME}
    ...    ${CUSTOMER_LAST_NAME}
    ...    ${CUSTOMER_EMAIL}
    ...    ${CUSTOMER_CITY}

Add Customer With Missing Fields Should Fail
    Valid Login
    Navigate To Customers Page
    Click Add Customer
    Submit Customer Form
    Page Should Contain    Please fill out this field.