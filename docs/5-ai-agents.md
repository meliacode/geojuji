# AI Agents

This optional guide installs command-line tools on macOS. Claude Code and Codex normally connect to remote models; Ollama can run models on your Mac.

## 1. Claude Code

:warning: Claude Code requires an eligible Claude subscription or an Anthropic Console account. Check the [official setup guide](https://code.claude.com/docs/en/setup) for account requirements and authentication options.

1. Install Claude Code with Homebrew:

    ```bash
    brew install --cask claude-code
    ```

2. Open a terminal in your project and start Claude Code:

    ```bash
    cd "$HOME/Sites/my-project"
    claude
    ```

3. Follow the prompts to sign in with your eligible account.

## 2. OpenAI Codex

:warning: Codex requires an eligible ChatGPT account or an OpenAI API key with API access. Check the [Codex documentation](https://developers.openai.com/codex/cli/) for current account requirements and configuration.

1. Install the Codex CLI with Homebrew:

    ```bash
    brew install --cask codex
    ```

2. Open a terminal in your project and start Codex:

    ```bash
    cd "$HOME/Sites/my-project"
    codex
    ```

3. Follow the prompts to sign in with your ChatGPT account or API key.

## 3. Ollama

1. Download and install [Ollama for macOS](https://ollama.com/download), then open the application.
2. Download and run a local model in the terminal:

    ```bash
    ollama run llama3.2
    ```

    The first run downloads the model. Enter a message to test it and type `/bye` to exit.
    Model size and performance depend on your Mac; browse the [model library](https://ollama.com/search) for alternatives.

3. Optionally, use a local model with a coding agent from your project directory:

    ```bash
    ollama launch claude
    # or, after installing Codex:
    ollama launch codex
    ```

    Follow the prompts to select a model. See the [Ollama quickstart](https://docs.ollama.com/quickstart) for details.

### Local model examples

Models come in different sizes: the `B` in a tag such as `8b` means billions of parameters. Larger variants generally need more disk space and memory and can be slower. The download size is not the total memory needed to run a model; leave room for macOS, other applications and the conversation context.

:bulb: Use [CanIRun.ai](https://canirun.ai/) to detect or select your hardware and estimate which models may run well. Its speed and memory figures are estimates, so test the model on your own Mac. On Apple Silicon, the CPU and GPU share unified memory.

| Model                                                     | Useful for                                                                                              |
| --------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| [Qwen3 Coder](https://ollama.com/library/qwen3-coder)     | Coding, writing tests and exploring front-end, mobile or hybrid application repositories with an agent. |
| [Qwen2.5 Coder](https://ollama.com/library/qwen2.5-coder) | Lightweight code suggestions and inline completion in a compatible editor extension.                    |
| [DeepSeek-R1](https://ollama.com/library/deepseek-r1)     | Reasoning through implementation choices, debugging and comparing approaches.                           |
| [Mistral Nemo](https://ollama.com/library/mistral-nemo)   | General questions, project explanations and documentation.                                              |
| [Qwen3 VL](https://ollama.com/library/qwen3-vl)           | Understanding a screenshot or mockup and generating front-end or mobile component code from it.         |

Check each model's page for variants, hardware requirements and license. A longer context can help with larger repositories, but does not automatically load every file: the agent selects what to provide, and longer contexts need more memory. Image input and inline completion also require a compatible client or editor extension.

### Useful Ollama commands

```bash
ollama pull qwen2.5-coder:1.5b         # Download a model or refresh its tag if an update is available
ollama run qwen2.5-coder:1.5b          # Download if needed and start a conversation
ollama list                            # List downloaded models
ollama show qwen2.5-coder:1.5b         # Show information about a model
ollama ps                              # List models currently loaded in memory
ollama stop qwen2.5-coder:1.5b         # Unload a model from memory
ollama rm qwen2.5-coder:1.5b           # Remove a downloaded model
```

Type `/bye` to leave an interactive conversation. For the full command list, see the [CLI reference](https://docs.ollama.com/cli).
