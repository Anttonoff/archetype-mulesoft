%dw 2.0
output application/json
fun getHttpErrorMessage(httpStatus)=
    httpStatus match {
        case 401 -> "Unauthorized"
        case 400 -> "Bad request"
        case 404 -> "Resource not found"
        case 405 -> "Method not allowed"
        case 406 -> "Not acceptable"
        case 415 -> "Unsupported media type"
        case 501 -> "Not Implemented"
        else -> "Internal Server Error"
    }
---
{
	"code": vars.httpStatus,
	"message": getHttpErrorMessage(vars.httpStatus),
	"transactionId": correlationId
}