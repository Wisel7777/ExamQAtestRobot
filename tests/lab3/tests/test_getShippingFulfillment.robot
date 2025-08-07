*** Settings ***
Library           RequestsLibrary

*** Variables ***
${BASE_URL}       https://api.ebay.com/sell/fulfillment/v1/order
${TOKEN}          Bearer <TON_JETON_OAUTH2>

*** Test Cases ***
[PASS] Get Shipping Fulfillment Valid
    Create Session    ebay    ${BASE_URL}    headers=${{"Authorization": "${TOKEN}"}}
    ${response}=    Get Request    ebay    /123456789012/shipping_fulfillment/1
    Should Be Equal As Numbers    ${response.status_code}    200

[FAIL] Get Shipping Fulfillment Invalid
    Create Session    ebay    ${BASE_URL}    headers=${{"Authorization": "${TOKEN}"}}
    ${response}=    Get Request    ebay    /INVALID_ID/shipping_fulfillment/999
    Should Be Equal As Numbers    ${response.status_code}    404