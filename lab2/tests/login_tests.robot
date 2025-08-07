*** Settings ***
Resource    ../resources/common.robot
Test Setup    Begin Web Test
Test Teardown    End Web Test

*** Test Cases ***
Valid Login Should Succeed
    Valid Login
    Page Should Contain    Customer Service

Invalid Login Should Show Error Message
    Input Email    ${INVALID_USERNAME}
    Input Password    ${INVALID_PASSWORD}
    Click Submit
    Error Message Should Be Visible