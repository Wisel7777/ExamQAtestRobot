*** Variables ***
# Configuration MongoDB
${MONGO_URI}         mongodb+srv://Wise:Y6JKSMDSmcq2i8K@cluster.mongodb.net/fakeStoreDB
${DB_NAME}           fakeStoreDB
${COLLECTION_NAME}   products

# Données de test
${VALID_PRODUCT}      {"title":"Test Product","price":9.99,"description":"Test description","category":"electronics","image":"https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg"}
${INVALID_PRODUCT}    {"price":"invalid"}