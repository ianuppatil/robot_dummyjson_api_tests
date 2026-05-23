*** Settings ***

*** Keywords ***
Get Product Response Schema
    ${schema}=    Evaluate    {"type": "object", "required": ["id", "title", "price"], "properties": {"id": {"type": "integer"}, "title": {"type": "string"}, "price": {"type": "number"}}}
    RETURN    ${schema}

Get Product Full Response Schema
    ${schema}=    Evaluate    {"type": "object", "additionalProperties": False, "required": ["id", "title", "description", "category", "price", "discountPercentage", "rating", "stock", "tags", "brand", "sku", "weight", "dimensions", "warrantyInformation", "shippingInformation", "availabilityStatus", "reviews", "returnPolicy", "minimumOrderQuantity", "meta", "images", "thumbnail"], "properties": {"id": {"type": "integer"}, "title": {"type": "string"}, "description": {"type": "string"}, "category": {"type": "string"}, "price": {"type": "number"}, "discountPercentage": {"type": "number"}, "rating": {"type": "number"}, "stock": {"type": "integer"}, "tags": {"type": "array", "items": {"type": "string"}}, "brand": {"type": "string"}, "sku": {"type": "string"}, "weight": {"type": "number"}, "dimensions": {"type": "object", "additionalProperties": False, "required": ["width", "height", "depth"], "properties": {"width": {"type": "number"}, "height": {"type": "number"}, "depth": {"type": "number"}}}, "warrantyInformation": {"type": "string"}, "shippingInformation": {"type": "string"}, "availabilityStatus": {"type": "string"}, "reviews": {"type": "array", "items": {"type": "object", "additionalProperties": False, "required": ["rating", "comment", "date", "reviewerName", "reviewerEmail"], "properties": {"rating": {"type": "number"}, "comment": {"type": "string"}, "date": {"type": "string"}, "reviewerName": {"type": "string"}, "reviewerEmail": {"type": "string"}}}}, "returnPolicy": {"type": "string"}, "minimumOrderQuantity": {"type": "integer"}, "meta": {"type": "object", "additionalProperties": False, "required": ["createdAt", "updatedAt", "barcode", "qrCode"], "properties": {"createdAt": {"type": "string"}, "updatedAt": {"type": "string"}, "barcode": {"type": "string"}, "qrCode": {"type": "string"}}}, "images": {"type": "array", "items": {"type": "string"}}, "thumbnail": {"type": "string"}}}
    RETURN    ${schema}

Get Login Response Schema
    ${schema}=    Evaluate    {"type": "object", "required": ["id", "username", "accessToken"], "properties": {"id": {"type": "integer"}, "username": {"type": "string"}, "accessToken": {"type": "string"}}}
    RETURN    ${schema}

Get Auth Me Response Schema
    ${schema}=    Evaluate    {"type": "object", "required": ["id", "username", "email"], "properties": {"id": {"type": "integer"}, "username": {"type": "string"}, "email": {"type": "string"}}}
    RETURN    ${schema}

Get Delete Response Schema
    ${schema}=    Evaluate    {"type": "object", "required": ["id", "isDeleted", "deletedOn"], "properties": {"id": {"type": "integer"}, "isDeleted": {"type": "boolean"}, "deletedOn": {"type": "string"}}}
    RETURN    ${schema}
