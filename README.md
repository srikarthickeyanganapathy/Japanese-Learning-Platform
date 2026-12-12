# JLPT Kanji Master

An offline study suite for 613 kanji across JLPT N5, N4, and N3. Use the guided lessons or jump into flashcards, quizzes, listening practice, and spaced review. The optional AI tutor runs through a model server on your computer.

## Start studying

Download or clone the repository and open [JLPT Kanji Master][suite] in a modern browser. Open **Guided Study** to pick a level and start a lesson. The study suite, including its bundled Japanese audio, works offline. You only need Python if you want to use the AI tutor.

| Feature | What you can do |
| --- | --- |
| Guided Study | Learn kanji with readings, example sentences, audio, and memory aids. Practice handwriting where stroke models are available. |
| Quiz Mode and Flashcards | Practice the deck by level or topic, review weak cards, or use Learn 10 Sprint to work through new kanji. |
| Kanji Index and Vocabulary | Search the kanji deck and N5 vocabulary, bookmark kanji, and save personal notes. |
| Review due | Revisit lesson questions and deck cards scheduled for spaced review. |
| Test Center | Take timed or untimed N5–N3 practice tests. Flag questions, resume after a reload, and review the answers after submitting. These tests use the included study material. |
| Mistake Notebook | Rework missed, unanswered, and flagged questions. Save notes and track recovered items. |
| Analytics | See lesson completion, reviews due, and test accuracy by level and skill across your latest 30 tests. |

## Use your own local AI model

The tutor uses an OpenAI-compatible chat server at `http://127.0.0.1:1234/v1`. Use LM Studio or another local server that provides `/v1/models` and `/v1/chat/completions`. Supply your own model. A model with Japanese language support works best for these lessons.

1. Install Python 3. Start your local model server on port `1234` and load a chat model.
2. From the repository folder, launch the suite.
   - On Windows, double-click [Start JLPT Tutor.cmd](Start%20JLPT%20Tutor.cmd) or run `python -B serve_kanji_tutor.py --reuse-model`.
   - On macOS or Linux, run `python3 -B serve_kanji_tutor.py --reuse-model`.
3. The launcher opens the local study suite with the tutor panel visible. If the browser does not open automatically, paste the full address printed by the launcher into your browser. Choose **Check connection** if the model is still starting.

The Windows launcher can also start an existing **Qwen3-4B-Instruct-2507 Q4_K_M** installation when it finds that model and the supported LM Studio Vulkan backend under `~/.lmstudio`. If you use a different model, start its server first.

Ask a general study question or choose **Ask about this kanji** in a lesson or **Ask about this question** during answer review. The tutor opens in a right-side panel on desktop and fills the screen on phones. Use **History** to search saved conversations and **New chat** to start fresh. The tutor includes relevant study entries with the prompt and lists them under **Study sources**. Chat history stays in the browser. The tutor sends the question, recent turns, and relevant study material to your local model server.

| Configuration | When to use it |
| --- | --- |
| `JLPT_LOCAL_MODEL_ID` | Select a specific chat model by its ID as reported by your server. The launcher otherwise prefers Qwen3-4B-Instruct-2507 when available, then picks an available chat model. |
| `JLPT_LOCAL_MODEL_KEY` | Supply a bearer token if your model server requires one. Set it in your local shell before launching. |
| `--port 8766` | Serve the study suite on a fixed port. The launcher normally starts at `8765` and tries another port when needed. The model server still uses `1234`. |
| `--no-browser` | Start the study server and open the printed URL yourself. |

The study server listens on `127.0.0.1`. If you publish the HTML on a static site, visitors can use the study features there and run the launcher on their own computer to use the tutor. Keep the launcher running while you use the local URL.

## Back up or move your progress

Use **Export JSON** and **Import JSON** in the suite footer to save or restore a backup. The browser stores progress separately for each address. If you move from the HTML file to the local tutor URL, export a backup from the file first and import it at the new address. Use the same process when changing browsers, computers, or the study server port. Backups can contain personal notes and tutor conversations.

## Files and credits

- [JLPT Kanji Master][suite] contains the study interface, decks, lessons, and audio. Open **Font, icon and Japanese voice credits** near the bottom of the suite for asset notices.
- [Start JLPT Tutor.cmd](Start%20JLPT%20Tutor.cmd) is the Windows launcher. [serve_kanji_tutor.py](serve_kanji_tutor.py) serves the app and connects it to the local model using Python's standard library.
- A few lessons refer to an optional textbook PDF. If you already have a copy, place it next to the HTML as `minna_no_nihongo_not_kanji.pdf` to use those page links. The study suite and tutor work without it.

[suite]: JLPT%20N5%20%C2%B7%20N4%20%C2%B7%20N3%20Kanji%20Master%20%E2%80%94%20613%20Kanji%20Interactive%20Suite.html
