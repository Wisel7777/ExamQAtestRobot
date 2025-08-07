*** Settings ***
Library     AppiumLibrary

*** Variables ***
${REMOTE_URL}     http://localhost:4723/wd/hub
${PLATFORM_NAME}  Android
${DEVICE_NAME}    emulator-5554
${APP}            ./APK/looma.apk

*** Test Cases ***
[PASS] Créer et afficher un produit
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    deviceName=${DEVICE_NAME}    app=${APP}
    Wait Until Page Contains Element    id=add_product_button
    Click Element    id=add_product_button
    Input Text    id=product_name    Rain Jacket Women Windbreaker
    Click Element    id=save_button
    Wait Until Page Contains    Rain Jacket Women Windbreaker
    Close Application