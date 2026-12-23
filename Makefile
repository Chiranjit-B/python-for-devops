install : 	
	#install commands
	python -m pip install --upgrade pip &&\
				pip install -r requirements.txt

format :
	#format commands
	black .

test :
	#test

lint : 
	#lint
	pylint --disable=R,C *.py mylib/*.py

deploy :
	#deploy

all : install test deploy