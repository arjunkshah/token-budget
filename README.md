# Token Budget

SuperCompress token budgeting skill for coding agents.

Install via [skills.sh](https://skills.sh):

```bash
skills install arjunkshah/token-budget
```

## What it does

This skill wraps the [SuperCompress NN](https://github.com/arjunkshah/supercompress-nn) (~5K parameter context compressor) as a coding agent skill. Before every LLM turn, it compresses the accumulated context to keep only the lines relevant to the current task.

- Cuts ~65% of tokens while preserving answer quality
- Runs in ~60ms on CPU
- Reduces API costs for agent loops

## Usage

Once installed, the skill automatically intercepts context before each LLM call in your agent loop. Configure the budget ratio in your agent\'s settings.

## Architecture

- **supercompress-nn**: The underlying neural network ([github.com/arjunkshah/supercompress-nn](https://github.com/arjunkshah/supercompress-nn))
- **supercompress**: Website + API ([github.com/arjunkshah/supercompress](https://github.com/arjunkshah/supercompress))
- **token-budget**: This skill ([github.com/arjunkshah/token-budget](https://github.com/arjunkshah/token-budget))

## License
MIT
