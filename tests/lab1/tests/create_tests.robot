*** Settings ***
Resource    ../resources/database.robot
Resource    ../resources/variables.robot
Suite Setup     Connect To MongoDB
Suite Teardown  Disconnect From MongoDB

*** Test Cases ***
Create Product With Valid Data Should Succeed
    ${response}=    Create Product    ${VALID_PRODUCT}
    Should Be Equal As Integers    ${response["status"]}    201
    Dictionary Should Contain Key    ${response}    insertedId

Create Product With Invalid Data Should Fail
    ${response}=    Create Product    ${INVALID_PRODUCT}
    Should Be Equal As Integers    ${response["status"]}    400
    Dictionary Should Contain Key    ${response}    error

Create Product With Missing Title Should Fail
    ${product_data}=    Create Dictionary
    ...    price=19.99
    ...    description=Produit sans titre
    ${response}=    Create Product    ${product_data}
    Should Be Equal As Integers    ${response["status"]}    400
    Should Contain    ${response["error"]}    required