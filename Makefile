.PHONY: push

push:
	@if [ -z "$(m)"]; then \
		echo "Please provide a commit message using 'make push m=\"your message\"'"; \
		exit 1; \
	fi
	@python3 -c 'import subprocess, re; \
	    tree = subprocess.check_output(["tree", "-I", ".git|.vscode|.vcd|.vvp|*.swp|*.swx|*.swpx|*.swpxc|*.swpxs|*.swpxs2|*.swpxs3|*.swpxs4|*.swpxs5|*.swpxs6|*.swpxs7|*.swpxs8|*.swpxs9|*.swpxs10"]).decode(); \
		readme = open("README.md").read(); \
		new_block = f"<!-- TREE_START -->\n```text\n{tree.strip()}\n```\n<!-- TREE_END -->"; \
		updated = re.sub(r"<!-- TREE_START -->.*?<!-- TREE_END -->", new_block, readme, flags=re.DOTALL); \
		open("README.md", "w").write(updated)' 

	git add .
	git commit -m "$(m)"
	git push