<table>
  <tr>
    <td valign="middle">
      <img src="https://raw.githubusercontent.com/wispsy/apiconn/main/docs/assets/apiconn-avatar.png" width="75" alt="apiconn mark" />
    </td>
    <td valign="middle">
      <h1>apiconn</h1>
      <a href="https://github.com/wispsy/apiconn/commits/main/"><img src="https://img.shields.io/github/checks-status/wispsy/apiconn/main?label=CI%20%F0%9F%8D%91" alt="CI 🍑" /></a>
      <a href="https://pypi.org/project/apiconn/"><img src="https://img.shields.io/pypi/v/apiconn?label=pypi" alt="pypi" /></a>
      <a href="https://www.python.org/downloads/"><img src="https://img.shields.io/badge/python-3.14%2B-blue" alt="python 3.14+" /></a>
    </td>
  </tr>
</table>

Operation-first REST and GraphQL API connections over
[requ](https://github.com/wispsy/requ). Python 3.14+, MIT.

## Quickstart

```sh
python -m pip install apiconn
```

With [Evok](https://github.com/wispsy/evok), add the package to your project's
dependencies in `pyproject.toml` and run the installer.

```sh
ev install
ev exec python -c "from apiconn import API, AsyncAPI"
```

```python
from apiconn import API

with API.rest('https://api.example.com/v1', token='selected-token') as api:
    users = api.resource('users')
    user = users.get(123)
    users.update(123, name='Ash')

    api.operation('activate_user', method='POST', path='users/{id}/activate')
    result = api.call('activate_user', id=123, json={'active': True})
```

```python
from apiconn import AsyncAPI

async def user_name():
    async with AsyncAPI.graphql('https://api.example.com/graphql') as api:
        data = await api.query('query { user { name } }')
        return data['user']['name']
```

- Explicit discoverable operations, optional input/output validators and Connector
  protocols. REST resource CRUD is a convenience over operations.
- Native GraphQL documents/variables, with partial data and errors preserved.
- Selected bearer/basic/header credentials, confined endpoints and finite JSON.
- Bounded page/cursor iteration with cycle detection and no automatic next-URL fetch.
- Sync and async interfaces with explicit owned/borrowed transport lifecycle.

HTTP methods, TLS, pooling, headers, timeouts and request/response bytes belong to
requ. Its async I/O runs in worker threads; canceling an await does not undo a
request already sent. Mutations are never automatically retried. No OAuth,
provider discovery, caching or persistence is installed implicitly.

See [the API contract](https://github.com/wispsy/apiconn/blob/main/docs/api.md) for examples, bounds and error semantics.
Run [the local service example](https://github.com/wispsy/apiconn/blob/main/examples/local_service.py) without external
credentials. `expose-api` serves APIs; apiconn consumes them. Other Wispsy packages
are optional consumers, not core dependencies.

## Development

With CPython 3.14, run `python scripts/verify.py` in a clean checkout.
See [native toolchain verification](https://github.com/wispsy/apiconn/blob/main/docs/native-toolchain.md) for details.
