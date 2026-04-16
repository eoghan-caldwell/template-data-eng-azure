import json
import logging
import azure.functions as func
from azure.storage.filedatalake import DataLakeServiceClient

def main(req: func.HttpRequest) -> func.HttpResponse:
    logging.info("Azure Function Validator triggered")

    container = req.params.get("container")
    path = req.params.get("path")

    if not container or not path:
        return func.HttpResponse(
            "Parameters 'container' and 'path' are required",
            status_code=400
        )

    try:
        service_client = DataLakeServiceClient.from_connection_string(
            conn_str=os.environ["ADLS_CONNECTION_STRING"]
        )

        fs_client = service_client.get_file_system_client(container)
        paths = list(fs_client.get_paths(path=path))

        if len(paths) == 0:
            return func.HttpResponse(
                json.dumps({"status": "fail", "reason": "No files found"}),
                status_code=500
            )

        result = {
            "status": "ok",
            "file_count": len(paths),
            "container": container,
            "path": path
        }

        return func.HttpResponse(json.dumps(result), status_code=200)

    except Exception as e:
        logging.exception("Validation failed")
        return func.HttpResponse(str(e), status_code=500)