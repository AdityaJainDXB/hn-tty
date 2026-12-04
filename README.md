# hn-tty

A Hacker News client for the terminal, written in Bash. Browse the front page with arrow keys, read comment threads, search, and look up users without opening a browser.

Built for Hack Club Bashed.


<img width="555" height="549" alt="Screenshot 2026-12-04 at 9 49 24 PM" src="https://github.com/user-attachments/assets/8901b317-a668-4119-967d-8e1b27e1c7fb" />


## Install

```sh
curl -fsSL https://raw.githubusercontent.com/AdityaJainDXB/hn-tty/main/install.sh | bash
```

You need `curl` and `jq`. On a Mac: `brew install jq`.

If `hn` isn't found after installing, add `~/.local/bin` to your PATH.

## Usage

```sh
hn                    # browse top stories
hn new 5              # 5 newest stories
hn ask                # Ask HN
hn search raspberry pi
hn read 8863          # read a story and its comments
hn user pg            # a user's profile
hn -h                 # help
```

## Keys

| Key | Action |
|-----|--------|
| ↑ ↓ or j k | move |
| Enter | read story and comments |
| o | open link in browser |
| n / p | next / previous page |
| q | quit |

## How it works

Stories come from the official [Hacker News API](https://github.com/HackerNews/API) and search uses the [Algolia HN API](https://hn.algolia.com/api). Stories and comments download in parallel, so pages load quickly. Comment threads show as an indented tree and open in `less`.
