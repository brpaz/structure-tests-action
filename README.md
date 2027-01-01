<div align="center">

<!-- Logo: add docs/images/logo.png and uncomment.
<img src="docs/images/logo.png" alt="Logo" width="128">
-->

# Structure Tests Action

[![CI](https://img.shields.io/github/actions/workflow/status/brpaz/structure-tests-action/ci.yml?branch=master&label=CI&logo=github&style=for-the-badge)](https://github.com/brpaz/structure-tests-action/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/brpaz/structure-tests-action?style=for-the-badge)](./LICENSE)
[![Release](https://img.shields.io/github/v/release/brpaz/structure-tests-action?style=for-the-badge)](https://github.com/brpaz/structure-tests-action/releases/latest)

</div>

> Run Container Structure Tests against Docker images

## 🚀 Getting started

Build the image, load it into the local Docker daemon and test it:

```yaml
steps:
  - uses: actions/checkout@v7
  - uses: docker/setup-buildx-action@v4
  - uses: docker/build-push-action@v7
    with:
      context: .
      load: true
      tags: myimage:test
  - uses: brpaz/structure-tests-action@v2
    with:
      image: myimage:test
```

Linux runners only, amd64 and arm64. The test file format is described in [Container Structure Tests](https://github.com/GoogleContainerTools/container-structure-test#command-tests).

## Usage

### Inputs

| Name         | Description                | Required | Default                |
| ------------ | -------------------------- | -------- | ---------------------- |
| `image`      | The Docker image to test   | Yes      |                        |
| `configFile` | Path to the config file    | No       | `structure-tests.yaml` |

## 🤝 Contributing

All contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## 🫶 Support

If this project is useful to you, you can help by:

- Giving it a ⭐ on GitHub
- [Reporting bugs and suggesting features](https://github.com/brpaz/structure-tests-action/issues)
- [Contributing a pull request](CONTRIBUTING.md)
- Sponsoring its development

<div align="center">

[![Sponsor on GitHub](https://img.shields.io/badge/Sponsor-db61a2?style=for-the-badge&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/brpaz)
[![Buy Me A Coffee](https://img.shields.io/badge/Buy_Me_A_Coffee-ffdd00?style=for-the-badge&logo=buymeacoffee&logoColor=black)](https://www.buymeacoffee.com/Z1Bu6asGV)

</div>

## 📃 License

This project is licensed under the MIT license - see the [LICENSE](LICENSE) file for details.

## 📩 Contact

- **Email:** [oss@brunopaz.dev](mailto:oss@brunopaz.dev)
- **Issues:** [GitHub Issues](https://github.com/brpaz/structure-tests-action/issues)
- **Source:** [https://github.com/brpaz/structure-tests-action](https://github.com/brpaz/structure-tests-action)
