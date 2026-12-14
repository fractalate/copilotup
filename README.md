# copilotup

Container for isolated [Copilot](https://github.com/features/copilot/cli) development.

## Setup

Build the image:

```bash
make
```

Make sure `copilotup` is in your path:

```bash
export PATH="$PATH:path/to/the/checkout"
```

Make sure you set `COPILOTUP_HOME_DIR` (maybe in your `.profile` or `.bashrc` file):

```bash
mkdir -p "$HOME/.copilotup/home"
export COPILOTUP_HOME_DIR="$HOME/.copilotup/home"
```

## Running

Run `copilotup` on your project start using Copilot on it:

```bash
copilotup path/to/my/project
```

## Config

I like to add the following to my custom `Dockerfile`:

```dockerfile
CMD ["copilot", "--allow-all"]
```

## Customized Container

You can extend this container and install additional tools relevant to your project. Here's an example `Dockerfile`:

```dockerfile
FROM localhost/copilotup:latest

COPY my_script.sh /usr/local/bin/my_script.sh
```

If you tag your custom container as `myproject-copilot` you can tell `copilotup` to use the custom image by creating a `.copilotup` file in the root of your project and setting `COPILOTUP_CONTAINER_IMAGE`:

```bash
COPILOTUP_CONTAINER_IMAGE=localhost/myproject-copilot:latest
```
