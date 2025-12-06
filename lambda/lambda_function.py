import json
import example_library

def lambda_handler(event, context):
    result = example_library.someFunction(context)
    return { "answer": result }
