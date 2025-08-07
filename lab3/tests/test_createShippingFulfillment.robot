*** Settings ***
Library           RequestsLibrary

*** Variables ***
${BASE_URL}       https://api.ebay.com/sell/fulfillment/v1/order
${TOKEN}          Bearer <TON_JETON_OAUTH2>

*** Test Cases ***
[PASS] Create Shipping Fulfillment Valid
    Create Session    ebay    ${BASE_URL}    headers=${{"Authorization": "${TOKEN}", "Content-Type": "application/json"}}
    ${body}=    Set Variable    {"trackingNumber":"1234567890","shippingCarrierCode":"UPS"}
    ${response}=    Post Request    ebay    /123456789012/shipping_fulfillment    data=${body}
    Should Be Equal As Numbers    ${response.status_code}    201

[FAIL] Create Shipping Fulfillment Invalid Order
    Create Session    ebay    ${BASE_URL}    headers=${{"Authorization": "${TOKEN}", "Content-Type": "application/json"}}
    ${body}=    Set Variable    {"invalidField":"invalid"}
    ${response}=    Post Request    ebay    /INVALID_ID/shipping_fulfillment    data=${body}
    Should Be Equal As Numbers    ${response.status_code}    400