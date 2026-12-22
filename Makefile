.PHONY: install run index test css
install:
	pip install -r requirements.txt

index:
	python -m src.indexer

run:
	python -m src.qa_chain

test:
	pytest --maxfail=1 --disable-warnings -q

# templates のクラスを変えたら実行し、static/app.css もコミットする（Node.js が必要）
css:
	npx --yes tailwindcss@3.4.17 -i styles/app.css -o static/app.css --minify
