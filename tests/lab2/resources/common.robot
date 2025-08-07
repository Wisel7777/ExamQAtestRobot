*** Settings ***
Library    SeleniumLibrary
Resource    page_objects/login_page.robot
Resource    page_objects/dashboard_page.robot
Resource    page_objects/customers_page.robot
Resource    test_data.robot

*** Keywords ***
Begin Web Test
    Open Login Page

End Web Test
    Close Browser

Valid Login
    Input Email    ${VALID_USERNAME}
    Input Password    ${VALID_PASSWORD}
    Click Submit
    Verify Dashboard Page Loaded

Add New Customer
    [Arguments]    ${first_name}    ${last_name}    ${email}    ${city}
    Navigate To Customers Page
    Click Add Customer
    Input Customer First Name    ${first_name}
    Input Customer Last Name    ${last_name}
    Input Customer Email    ${email}
    Input Customer City    ${city}
    Submit Customer Form
    Verify Customer Added Successfully