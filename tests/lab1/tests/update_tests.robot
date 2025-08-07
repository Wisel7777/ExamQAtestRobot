*** Settings ***
Resource    ../resources/database.robot
Resource    ../resources/variables.robot
Suite Setup     Connect To MongoDB
Suite Teardown  Disconnect From MongoDB

*** Test Cases ***
Update Existing Product Should Succeed
    ${product}=    Create Product    ${VALID_PRODUCT}
    ${product_id}=    Set Variable    ${product["insertedId"]}
    ${update_data}=    Create Dictionary    price=29.99
    ${response}=    Update Product    ${product_id}    ${update_data}
    Should Be Equal As Integers    ${response["status"]}    200
    Should Be Equal As Integers    ${response["modifiedCount"]}    1

Update Non-Existent Product Should Fail
    ${update_data}=    Create Dictionary    price=29.99
    ${response}=    Update Product    000000000000000000000000    ${update_data}
    Should Be Equal As Integers    ${response["status"]}    404

Update With Invalid Data Should Fail
    ${product}=    Create Product    ${VALID_PRODUCT}
    ${product_id}=    Set Variable    ${product["insertedId"]}
    ${update_data}=    Create Dictionary    price=-10
    ${response}=    Update Product    ${product_id}    ${update_data}
    Should Be Equal As Integers    ${response["status"]}    400