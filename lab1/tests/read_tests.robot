*** Settings ***
Resource    ../resources/database.robot
Resource    ../resources/variables.robot
Suite Setup     Connect To MongoDB
Suite Teardown  Disconnect From MongoDB

*** Test Cases ***
Get Existing Product Should Succeed
    ${product}=    Create Product    ${VALID_PRODUCT}
    ${product_id}=    Set Variable    ${product["insertedId"]}
    ${response}=    Get Product By Id    ${product_id}
    Should Be Equal As Integers    ${response["status"]}    200
    Dictionary Should Contain Key    ${response["product"]}    title

Get Non-Existent Product Should Fail
    ${response}=    Get Product By Id    000000000000000000000000
    Should Be Equal As Integers    ${response["status"]}    404
    Should Contain    ${response["error"]}    not found

Get Product With Invalid ID Should Fail
    ${response}=    Get Product By Id    invalid_id
    Should Be Equal As Integers    ${response["status"]}    400