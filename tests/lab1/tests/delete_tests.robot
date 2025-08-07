*** Settings ***
Resource    ../resources/database.robot
Resource    ../resources/variables.robot
Suite Setup     Connect To MongoDB
Suite Teardown  Disconnect From MongoDB

*** Test Cases ***
Delete Existing Product Should Succeed
    ${product}=    Create Product    ${VALID_PRODUCT}
    ${product_id}=    Set Variable    ${product["insertedId"]}
    ${response}=    Delete Product    ${product_id}
    Should Be Equal As Integers    ${response["status"]}    200
    Should Be Equal As Integers    ${response["deletedCount"]}    1

Delete Non-Existent Product Should Fail
    ${response}=    Delete Product    000000000000000000000000
    Should Be Equal As Integers    ${response["status"]}    404

Delete Product With Invalid ID Should Fail
    ${response}=    Delete Product    invalid_id
    Should Be Equal As Integers    ${response["status"]}    400