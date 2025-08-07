*** Settings ***
Library    pymongo

*** Keywords ***
Connect To MongoDB
    ${client}=    Evaluate    pymongo.MongoClient("${MONGO_URI}")    pymongo
    Set Global Variable    ${client}
    ${db}=    Call Method    ${client}    ${DB_NAME}
    Set Global Variable    ${db}
    ${collection}=    Call Method    ${db}    ${COLLECTION_NAME}
    Set Global Variable    ${collection}

Disconnect From MongoDB
    Call Method    ${client}    close

Create Product
    [Arguments]    ${product_data}
    ${result}=    Run Keyword And Return Status
    ...    Call Method    ${collection}    insert_one    ${product_data}
    IF    not ${result}
        RETURN    {"error": "Failed to insert product", "status": 400}
    END
    RETURN    {"status": 201, "insertedId": "${result.inserted_id}"}

Get Product By Id
    [Arguments]    ${product_id}
    ${product}=    Call Method    ${collection}    find_one    {"_id": ObjectId("${product_id}")}
    IF    not ${product}
        RETURN    {"error": "Product not found", "status": 404}
    END
    RETURN    {"status": 200, "product": ${product}}

Update Product
    [Arguments]    ${product_id}    ${update_data}
    ${result}=    Call Method    ${collection}    update_one
    ...    {"_id": ObjectId("${product_id}")}
    ...    {"$set": ${update_data}}
    IF    ${result.modified_count} == 0
        RETURN    {"error": "Product not found or not modified", "status": 404}
    END
    RETURN    {"status": 200, "modifiedCount": ${result.modified_count}}

Delete Product
    [Arguments]    ${product_id}
    ${result}=    Call Method    ${collection}    delete_one    {"_id": ObjectId("${product_id}")}
    IF    ${result.deleted_count} == 0
        RETURN    {"error": "Product not found", "status": 404}
    END
    RETURN    {"status": 200, "deletedCount": ${result.deleted_count}}