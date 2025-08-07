*** Settings ***
Library     AppiumLibrary

*** Variables ***
${REMOTE_URL}     http://localhost:4723/wd/hub
${PLATFORM_NAME}  Android
${DEVICE_NAME}    emulator-5554
${APP}            ./APK/looma.apk

*** Test Cases ***
[PASS] Authentification réussie
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    deviceName=${DEVICE_NAME}    app=${APP}
    Wait Until Page Contains Element    id=login_email
    Input Text    id=login_email    user@example.com
    Input Text    id=login_password    Password123
    Click Element    id=login_button
    Wait Until Page Contains    Dashboard
    Close Application