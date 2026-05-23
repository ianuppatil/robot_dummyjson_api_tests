from jsonschema import validate


def validate_json_schema(instance, schema):
    """Validate a JSON-like response body against a JSON schema."""
    validate(instance=instance, schema=schema)

