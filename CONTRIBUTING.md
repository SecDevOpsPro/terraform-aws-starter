# Contributing to Terraform AWS Starter

Thank you for your interest in contributing to this project! This document provides guidelines and instructions for contributing.

## Code of Conduct

This project adheres to a code of conduct. By participating, you are expected to uphold this code.

## How to Contribute

### Reporting Issues

- Use GitHub Issues to report bugs
- Include detailed information about the issue
- Provide steps to reproduce the problem
- Include Terraform version and provider versions

### Suggesting Enhancements

- Use GitHub Issues for feature requests
- Clearly describe the enhancement and its benefits
- Provide examples of how it would be used

### Pull Requests

1. **Fork the repository** and create your branch from `main`
2. **Make your changes** following the coding standards
3. **Test your changes** thoroughly
4. **Update documentation** as needed
5. **Submit a pull request**

## Development Guidelines

### Terraform Code Standards

1. **Formatting**: Always run `terraform fmt -recursive`
2. **Validation**: Ensure `terraform validate` passes
3. **Documentation**: Update module READMEs
4. **Variables**: Use descriptive names and include descriptions
5. **Outputs**: Document all outputs
6. **Security**: Follow security best practices

### Module Structure

Each module should include:

- `main.tf` - Resource definitions
- `variables.tf` - Input variables
- `outputs.tf` - Output values
- `README.md` - Documentation
- `versions.tf` - Provider requirements (if needed)

### Commit Messages

Use clear, descriptive commit messages:

- Start with a verb (Add, Update, Fix, Remove, etc.)
- Keep the first line under 50 characters
- Provide additional details in the body if needed

Example:

```
Add CloudWatch alarms to RDS module

- Add CPU utilization alarm
- Add storage space alarm
- Update documentation
```

### Testing

Before submitting a PR:

1. Run `terraform fmt -recursive`
2. Run `terraform validate`
3. Test with `terraform plan`
4. Update tests if applicable

### Documentation

- Keep README files up to date
- Document all variables and outputs
- Include usage examples
- Update CHANGELOG.md

## Pull Request Process

1. **Update the CHANGELOG.md** with details of changes
2. **Update documentation** for any changed functionality
3. **Ensure CI/CD checks pass**
4. **Request review** from maintainers
5. **Address feedback** and make necessary changes

## Questions?

Feel free to open an issue for questions or reach out to the maintainers.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
