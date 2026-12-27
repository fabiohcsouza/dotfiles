# Asks each address for its status. Windmill installs the import by itself and builds
# the form from the arguments of `main`; what it returns is the job's result.
import httpx2


def main(urls: list[str] = ["https://example.com", "https://www.windmill.dev"]) -> list[dict]:
    results = []
    with httpx2.Client(timeout=10, follow_redirects=True) as client:
        for url in urls:
            try:
                response = client.get(url)
                results.append({"url": url, "up": response.is_success, "status": response.status_code})
            except httpx2.HTTPError as error:
                results.append({"url": url, "up": False, "error": str(error)})
    return results
